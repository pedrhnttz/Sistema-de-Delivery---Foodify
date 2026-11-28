from app.extensions import db

class Product(db.Model):
    __tablename__ = "produtos"

    id = db.Column(db.Integer, primary_key=True)

    restaurant_id = db.Column(
        db.Integer,
        db.ForeignKey("restaurantes.id"),
        nullable=False
    )

    name = db.Column(db.String(150), nullable=False)
    food_type = db.Column(db.String(100), nullable=False)
    price = db.Column(db.Numeric(10, 2), nullable=False)

    def __repr__(self):
        return f"<Product {self.name}>"