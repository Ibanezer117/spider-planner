"""Todo item component."""

def:pub TodoItem(todo: dict, onToggle: any, onDelete: any) -> any {
    return
        <div
            className={(
                "todo-item overdue"
                if (
                    todo.due_date
                    and (Date.parse(todo.due_date) < Date.now())
                    and not todo.completed
                )
                else "todo-item"
            )}
        >
            <input
                type="checkbox"
                checked={todo.completed}
                onChange={lambda -> None { onToggle(todo.id);}}
                className="todo-checkbox"
            />
            <span
                className={("todo-title-completed" if todo.completed else "todo-title")}
            >
                {todo.title}
            </span>
            {(
                <span className="category-badge">
                    {todo.category}
                </span>
            )
            if todo.category and todo.category != "other"
            else None}
            {(
                <span
                    className={"priority-badge priority-" + (
                        todo.priority if todo.priority else "medium"
                    )}
                >
                    {(todo.priority or "medium").upper()}
                </span>
            )
            if todo.priority
            else None}
            {(
                <span className="due-date">
                    {todo.due_date}
                </span>
            )
            if todo.due_date
            else None}
            {(
                <span className="tags-list">
                    {[
                        <span className="tag-pill">
                            {t.trim()}
                        </span> for t in (todo.tags.split(",") if todo.tags else [])
                    ]}
                </span>
            )
            if todo.tags and todo.tags.length > 0
            else None}
            <button
                onClick={lambda -> None { onDelete(todo.id);}}
                className="todo-delete-btn"
            >
                ×
            </button>
        </div>;
}
