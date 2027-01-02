<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>NexusShop</title>
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;900&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#fbfafc;--card:#fff;--ink:#24122b;--mute:#6d5f74;--line:#e6dfea;--plum:#4b1d52;--pink:#ffa8d2;--tint:#f1ebf4}
@media(prefers-color-scheme:dark){:root{color-scheme:dark;--bg:#160d1a;--card:#221527;--ink:#f8effa;--mute:#bcaac2;--line:#3d2b44;--plum:#6d3277;--tint:#2d1d33}}
*{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth}
body{font:16px/1.55 Nunito,system-ui,sans-serif;background:var(--bg);color:var(--ink)}
a{color:inherit;text-decoration:none}
button,input{font:inherit;color:inherit}
button{cursor:pointer;border:0;background:none}
:focus-visible{outline:3px solid #e0559b;outline-offset:2px}
.wrap{max-width:1200px;margin:auto;padding:0 20px}
header{position:sticky;top:0;z-index:5;background:var(--bg);border-bottom:1px solid var(--line)}
header .wrap{display:flex;flex-wrap:wrap;align-items:center;gap:12px 28px;padding-block:12px}
.brand,h1,h2,.price{font-family:Nunito,system-ui,sans-serif}
.brand{font-size:20px;font-weight:700}
#search{flex:1;min-width:180px;padding:11px 18px;border:1px solid transparent;border-radius:10px;background:var(--tint)}
nav{display:flex;gap:22px;font-weight:600}
nav a:hover{text-decoration:underline;text-underline-offset:6px}
.btn{padding:10px 20px;border-radius:10px;font-weight:600;background:var(--plum);color:#fff}
.btn:hover{filter:brightness(1.15)}
.yellow{background:var(--pink);color:#24122b}
h1{font-size:clamp(34px,6.5vw,76px);line-height:1.08;font-weight:700;letter-spacing:-.02em}
h2{font-size:26px;line-height:1.25;margin-bottom:18px}
.hero{margin-top:24px;padding:clamp(32px,6vw,72px);background:var(--plum);color:#fff;border-radius:28px 28px 140px 28px}
.hero h1{color:var(--pink)}
.hero p{max-width:46ch;margin-top:18px;font-size:18px}
.chips{display:flex;gap:24px;overflow-x:auto;margin:32px 0 24px;border-bottom:1px solid var(--line)}
.chips button{white-space:nowrap;padding:10px 2px;font-weight:600;color:var(--mute);border-bottom:3px solid transparent}
.chips button[aria-pressed=true]{color:var(--ink);border-color:var(--ink)}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(240px,1fr));gap:36px 20px}
.item{display:flex;flex-direction:column;gap:6px}
.item .row{margin-top:auto;padding-top:6px}
.pic{position:relative;aspect-ratio:1;background:var(--tint);border-radius:14px;overflow:hidden}
.pic img,.deal img{width:100%;height:100%;object-fit:cover}
.tag{position:absolute;left:10px;top:10px;padding:3px 10px;border-radius:6px;font-weight:600;font-size:13px}
.wish{position:absolute;right:10px;top:10px;width:38px;height:38px;border-radius:50%;background:#fff;color:#24122b;font-size:20px}
.wish[aria-pressed=true]{background:var(--pink)}
.row{display:flex;justify-content:space-between;align-items:center;gap:8px}
s,small{color:var(--mute);font-size:14px}
.deal{display:grid;grid-template-columns:1.2fr 1fr;background:var(--pink);color:#24122b;border-radius:140px 28px 28px 28px;overflow:hidden;margin-top:72px}
.deal>div{padding:44px 36px}
.deal img{min-height:260px}
.deal s{color:#24122b}
.price{font-size:40px;font-weight:700}
#timer{font-size:22px;font-weight:600;font-variant-numeric:tabular-nums;margin:8px 0 20px}
section{scroll-margin-top:140px}
.block{margin-top:72px}
.quotes{display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:28px}
.quotes figure{border-top:3px solid var(--ink);padding-top:16px}
.quotes blockquote{font-size:18px}
.quotes figcaption{margin-top:12px;color:var(--mute);font-size:14px}
form{display:flex;flex-wrap:wrap;gap:10px;max-width:560px}
form input{flex:1;min-width:220px;padding:11px 16px;border-radius:10px;border:1px solid var(--line);background:var(--card)}
footer{margin-top:72px;border-top:1px solid var(--line);padding:24px 0;color:var(--mute)}
dialog{margin:0 0 0 auto;height:100%;max-height:100%;width:min(400px,100%);border:0;padding:22px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0008}
.line{display:flex;justify-content:space-between;gap:10px;padding:12px 0;border-bottom:1px solid var(--line)}
@media(max-width:700px){.deal{grid-template-columns:1fr;border-radius:80px 20px 20px 20px}.hero{border-radius:20px 20px 80px 20px}.grid{grid-template-columns:1fr 1fr;gap:24px 10px}nav{display:none}.item .row{flex-direction:column;align-items:stretch}}
@media(prefers-reduced-motion:reduce){html{scroll-behavior:auto}}
/* bright theme */
:root{--bg:#fffdf5;--card:#fff;--ink:#1b1646;--mute:#5d5880;--line:#e8e4f5;--tint:#eef4ff}
@media(prefers-color-scheme:dark){:root{--bg:#15122e;--card:#221d45;--ink:#fffdf5;--mute:#bdb8e0;--line:#3a3466;--tint:#262150}}
header{background:#ffd60a;color:#1b1646;border:0}
#search{background:#fff;color:#1b1646;border-radius:99px}
.btn{background:#d6246e;color:#fff;border-radius:99px}
.yellow{background:#ffd60a;color:#1b1646}
header .btn{background:#1b1646;color:#fff}
.hero{background:#4536e8;border-radius:32px}
.hero h1{color:#ffe45e}
.chips{border:0;gap:10px;padding:4px}
.chips button{padding:8px 18px;border:0;border-radius:99px;background:#c9f4e4;color:#1b1646}
.chips button:nth-child(3n+2){background:#ffd9e8}
.chips button:nth-child(3n){background:#dcd7ff}
.chips button[aria-pressed=true]{background:#1b1646;color:#fff;box-shadow:0 0 0 2px #ffd60a}
.item{background:var(--card);padding:10px;border:2px solid var(--line);border-radius:22px}
.item:nth-child(4n+1) .pic{background:#ffd9e8}
.item:nth-child(4n+2) .pic{background:#c9f4e4}
.deal{background:#ff8a3d;border-radius:32px;color:#1b1646}
.deal s{color:#1b1646}
.quotes figure{border:0;border-radius:22px;padding:22px;background:#c9f4e4;color:#1b1646}
.quotes figure:nth-child(2n){background:#ffd9e8}
.quotes figcaption{color:#1b1646}
@media(max-width:700px){.item{padding:6px}}
</style>
</head>
<body>
<header><div class="wrap">
  <a class="brand" href="#">NexusShop</a>
  <input id="search" type="search" placeholder="Search products" aria-label="Search products">
  <nav><a href="#shop">Shop</a><a href="#deal">Deal</a><a href="#reviews">Reviews</a></nav>
  <button class="btn" id="openCart">Cart (<span id="count">0</span>)</button>
</div></header>

<main class="wrap">
  <div class="hero">
    <h1>Good things,<br>ready to ship.</h1>
    <p>Fashion, tech and accessories, with free shipping on your first order.</p>
  </div>

  <section id="shop">
    <div class="chips" id="chips"></div>
    <div class="grid" id="grid" aria-live="polite"></div>
  </section>

  <section id="deal" class="deal">
    <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80" alt="MacBook Air M2">
    <div>
      <h2>MacBook Air M2</h2>
      <p>Only 12 left at this price.</p>
      <p><span class="price">$999</span> <s>$1,199</s></p>
      <p id="timer"></p>
      <button class="btn" data-add="9">Add to cart</button>
    </div>
  </section>

  <section id="reviews" class="block"><h2>From our customers</h2><div class="quotes" id="quotes"></div></section>

  <section class="block">
    <h2>Get new arrivals by email</h2>
    <form id="news"><input type="email" required placeholder="you@example.com" aria-label="Email"><button class="btn">Subscribe</button></form>
    <p id="msg" role="status"></p>
  </section>
</main>

<footer><div class="wrap">© <span id="year"></span> NexusShop</div></footer>

<dialog id="cart">
  <div class="row"><h2>Your cart</h2><button id="closeCart">Close</button></div>
  <div id="lines"></div>
</dialog>

<script>
const $ = id => document.getElementById(id);
const img = id => `https://images.unsplash.com/photo-${id}?auto=format&fit=crop&w=600&q=80`;
const P = [
 [1,'iPhone 14 Pro Max',1099,1199,5,128,'Smartphones','1601784551446-20c9e07cdbdb'],
 [2,'MacBook Pro 14"',1999,0,4,86,'Laptops','1593642632823-8f785ba67e45'],
 [3,'Apple Watch Series 8',349,399,5,214,'Accessories','1529374255404-311a2a4f1fd9'],
 [4,'Nike Air Max 270',150,0,4,53,'Footwear','1542272604-787c3835535d'],
 [5,'Sony A7 IV Camera',2499,0,5,42,'Gadgets','1526170375885-4d8ecf77b99f'],
 [6,'Chanel No. 5',120,0,5,189,'Accessories','1585386959984-a4155224a1ad'],
 [7,'Travel Backpack',79,99,4,67,'Accessories','1551232864-3f0890e580d9'],
 [8,'Sony WH-1000XM5',399,0,5,156,'Gadgets','1600185365483-26d7a4cc7519']
];
const byId = id => id === 9 ? [9,'MacBook Air M2',999] : P.find(p => p[0] === id);
const money = n => '$' + n.toLocaleString('en-US');
const cart = {}, wished = new Set();
let cat = 'All';

function render() {
  const q = $('search').value.trim().toLowerCase();
  const list = P.filter(p => (cat === 'All' || p[6] === cat) && (p[1] + ' ' + p[6]).toLowerCase().includes(q));
  $('chips').innerHTML = ['All','Smartphones','Laptops','Clothing','Gadgets','Footwear','Accessories']
    .map(c => `<button data-cat="${c}" aria-pressed="${c === cat}">${c}</button>`).join('');
  $('grid').innerHTML = list.map(([id,name,price,old,stars,reviews,,pic]) => `
    <article class="item">
      <div class="pic"><img src="${img(pic)}" alt='${name}' loading="lazy">
        ${old ? '<span class="tag yellow">Sale</span>' : ''}
        <button class="wish" data-wish="${id}" aria-label="Wishlist" aria-pressed="${wished.has(id)}">${wished.has(id) ? '♥' : '♡'}</button></div>
      <strong>${name}</strong>
      <small>${'★'.repeat(stars)} (${reviews})</small>
      <div class="row"><span><strong>${money(price)}</strong> ${old ? `<s>${money(old)}</s>` : ''}</span>
      <button class="btn" data-add="${id}">Add</button></div>
    </article>`).join('') || '<p>No products here yet. Try another category or search.</p>';
}

function renderCart() {
  const items = Object.entries(cart).map(([id,qty]) => [byId(+id), qty]);
  $('count').textContent = items.reduce((n,[,q]) => n + q, 0);
  $('lines').innerHTML = items.length
    ? items.map(([p,q]) => `<div class="line"><span>${p[1]} × ${q}<br><button data-remove="${p[0]}"><small>Remove one</small></button></span><strong>${money(p[2]*q)}</strong></div>`).join('')
      + `<div class="line"><strong>Total</strong><strong>${money(items.reduce((s,[p,q]) => s + p[2]*q, 0))}</strong></div>`
    : '<p>Your cart is empty. Add something from the shop.</p>';
}

document.addEventListener('click', e => {
  const b = e.target.closest('button');
  if (!b) return;
  const { add, remove, wish, cat: c } = b.dataset;
  if (add) {
    cart[add] = (cart[add] || 0) + 1; renderCart();
    const text = b.textContent;
    if (text !== 'Added') { b.textContent = 'Added'; setTimeout(() => b.textContent = text, 1000); }
  }
  if (remove) { if (--cart[remove] < 1) delete cart[remove]; renderCart(); }
  if (wish) { wished.has(+wish) ? wished.delete(+wish) : wished.add(+wish); render(); }
  if (c) { cat = c; render(); }
  if (b.id === 'openCart') $('cart').showModal();
  if (b.id === 'closeCart') $('cart').close();
});
$('search').addEventListener('input', render);
$('news').addEventListener('submit', e => { e.preventDefault(); e.target.reset(); $('msg').textContent = 'Subscribed. Watch your inbox.'; });

$('quotes').innerHTML = [
 ['Fast shipping and excellent support. The product exceeded my expectations!','Ava Martin'],
 ['Great selection and smooth checkout. Will definitely shop again.','Michael Lee'],
 ['Love the quality and the packaging. Everything arrived in perfect condition.','Sophia Chen'],
 ['Amazing prices on electronics. The M2 MacBook deal was unbeatable.','James Wilson']
].map(([t,n]) => `<figure><blockquote>“${t}”</blockquote><figcaption>${n}</figcaption></figure>`).join('');

const end = Date.now() + (24*60 + 36) * 60000;
function tick() {
  const s = Math.max(0, Math.floor((end - Date.now()) / 1000));
  const pad = n => String(n).padStart(2,'0');
  $('timer').textContent = `Ends in ${pad(Math.floor(s/3600))}:${pad(Math.floor(s/60)%60)}:${pad(s%60)}`;
}
tick(); setInterval(tick, 1000);
$('year').textContent = new Date().getFullYear();
render(); renderCart();
</script>
</body>
</html>
