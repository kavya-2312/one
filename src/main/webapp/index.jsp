
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NexusShop</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #101010;
    color: white;
}

header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 22px 7%;
    background: #181818;
    position: sticky;
    top: 0;
}

.logo {
    font-size: 25px;
    font-weight: bold;
    color: #c6ff4d;
}

nav a {
    color: white;
    text-decoration: none;
    margin: 0 15px;
}

nav a:hover {
    color: #c6ff4d;
}

.cart {
    background: #c6ff4d;
    color: black;
    padding: 10px 18px;
    border-radius: 25px;
    font-weight: bold;
    border: none;
    cursor: pointer;
}

.hero {
    padding: 100px 7%;
    background: linear-gradient(120deg, #202020, #101010);
    min-height: 390px;
    display: flex;
    align-items: center;
}

.hero h1 {
    font-size: clamp(38px, 6vw, 65px);
    max-width: 650px;
    margin: 15px 0;
}

.hero h1 span {
    color: #c6ff4d;
}

.hero p {
    color: #aaa;
    margin-bottom: 25px;
    line-height: 1.7;
}

.btn {
    background: #c6ff4d;
    color: black;
    padding: 14px 25px;
    border: none;
    border-radius: 6px;
    font-weight: bold;
    cursor: pointer;
}

.section {
    padding: 65px 7%;
}

.section h2 {
    font-size: 30px;
    margin-bottom: 25px;
}

.categories {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 15px;
}

.category {
    padding: 28px;
    background: #202020;
    border-radius: 12px;
    text-align: center;
    cursor: pointer;
    transition: .3s;
}

.category:hover {
    background: #c6ff4d;
    color: black;
    transform: translateY(-5px);
}

.category h3 {
    font-size: 17px;
}

.products {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
}

.product {
    background: #1d1d1d;
    border-radius: 12px;
    overflow: hidden;
    transition: .3s;
}

.product:hover {
    transform: translateY(-6px);
}

.product img {
    width: 100%;
    height: 210px;
    object-fit: cover;
}

.product-info {
    padding: 18px;
}

.product-info h3 {
    font-size: 17px;
    margin-bottom: 10px;
}

.price {
    color: #c6ff4d;
    font-size: 20px;
    font-weight: bold;
    margin-bottom: 15px;
}

.product button {
    width: 100%;
    padding: 12px;
    background: #c6ff4d;
    border: none;
    border-radius: 6px;
    font-weight: bold;
    cursor: pointer;
}

.product button:hover {
    background: white;
}

.deal {
    background: #c6ff4d;
    color: black;
    border-radius: 15px;
    padding: 45px;
    text-align: center;
}

.deal h2 {
    font-size: 35px;
}

.deal button {
    margin-top: 20px;
    padding: 13px 25px;
    background: black;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

footer {
    background: #181818;
    text-align: center;
    padding: 30px;
    color: #999;
}

@media(max-width: 900px) {
    .products {
        grid-template-columns: repeat(2, 1fr);
    }

    .categories {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media(max-width: 600px) {
    header {
        padding: 18px 5%;
    }

    nav {
        display: none;
    }

    .hero {
        padding: 70px 6%;
    }

    .section {
        padding: 45px 5%;
    }

    .products {
        gap: 12px;
    }

    .product img {
        height: 150px;
    }

    .product-info {
        padding: 12px;
    }

    .product-info h3 {
        font-size: 14px;
    }

    .deal {
        padding: 30px 15px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">NEXUS<span>SHOP.</span></div>

    <nav>
        <a href="#">Home</a>
        <a href="#categories">Categories</a>
        <a href="#products">Products</a>
        <a href="#deals">Deals</a>
    </nav>

    <button class="cart" onclick="showCart()">
        🛒 Cart (<span id="cartCount">0</span>)
    </button>
</header>

<section class="hero">
    <div>
        <p>WELCOME TO NEXUSSHOP</p>
        <h1>Upgrade Your <span>Everyday</span> Lifestyle.</h1>
        <p>Discover premium technology, fashion and accessories at amazing prices.</p>
        <button class="btn" onclick="location.href='#products'">
            Explore Products →
        </button>
    </div>
</section>

<section class="section" id="categories">
    <h2>Explore Categories</h2>

    <div class="categories">
        <div class="category" onclick="filterProducts('Phone')">
            <h3>📱 Smartphones</h3>
        </div>

        <div class="category" onclick="filterProducts('Laptop')">
            <h3>💻 Laptops</h3>
        </div>

        <div class="category" onclick="filterProducts('Watch')">
            <h3>⌚ Watches</h3>
        </div>

        <div class="category" onclick="filterProducts('Headphones')">
            <h3>🎧 Audio</h3>
        </div>
    </div>
</section>

<section class="section" id="products">
    <h2>Trending Products</h2>

    <input
        type="text"
        id="search"
        placeholder="Search products..."
        oninput="filterProducts(this.value)"
        style="padding:13px;width:100%;max-width:350px;margin-bottom:25px;border-radius:6px;border:none;"
    >

    <div class="products" id="productList"></div>
</section>

<section class="section" id="deals">
    <div class="deal">
        <h2>⚡ Special Offers</h2>
        <p>Discover amazing products at unbeatable prices.</p>
        <button onclick="location.href='#products'">
            Shop Now →
        </button>
    </div>
</section>

<footer>
    <h3 style="color:#c6ff4d;margin-bottom:10px;">NEXUSSHOP.</h3>
    <p>© 2026 NexusShop. All Rights Reserved.</p>
</footer>

<script>
const products = [
    {
        name: "iPhone 15 Pro",
        price: 999,
        category: "Phone",
        image: "https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=500"
    },
    {
        name: "MacBook Pro",
        price: 1499,
        category: "Laptop",
        image: "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500"
    },
    {
        name: "Smart Watch",
        price: 249,
        category: "Watch",
        image: "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500"
    },
    {
        name: "Headphones",
        price: 199,
        category: "Headphones",
        image: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500"
    }
];

let cartCount = 0;

function renderProducts(items) {
    const list = document.getElementById("productList");

    list.innerHTML = items.map((product, index) => `
        <div class="product">
            <img src="${product.image}" alt="${product.name}">
            <div class="product-info">
                <h3>${product.name}</h3>
                <div class="price">$${product.price}</div>
                <button onclick="addToCart()">
                    Add to Cart +
                </button>
            </div>
        </div>
    `).join("");
}

function addToCart() {
    cartCount++;
    document.getElementById("cartCount").textContent = cartCount;
}

function showCart() {
    alert("Your cart contains " + cartCount + " items.");
}

function filterProducts(query) {
    const filtered = products.filter(product =>
        product.name.toLowerCase().includes(query.toLowerCase()) ||
        product.category.toLowerCase().includes(query.toLowerCase())
    );

    renderProducts(filtered);
}

renderProducts(products);
</script>

</body>
</html>
