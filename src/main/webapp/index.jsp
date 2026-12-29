<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>NexusShop</title>
<link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,400;12..96,600;12..96,800&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#eef1f7;--card:#fff;--ink:#101a3a;--mute:#56607e;--line:#d5dbea;--blue:#2743e3;--yellow:#ffd23f}
@media(prefers-color-scheme:dark){:root{color-scheme:dark;--bg:#0d1228;--card:#171e3b;--ink:#eef1ff;--mute:#a7b0d0;--line:#2c365e;--blue:#4a63f0}}
*{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth}
body{font:16px/1.5 'Bricolage Grotesque',system-ui,sans-serif;background:var(--bg);color:var(--ink)}
a{color:inherit;text-decoration:none}
button,input{font:inherit;color:inherit}
button{cursor:pointer;border:0;background:none}
:focus-visible{outline:3px solid var(--yellow);outline-offset:2px}
.wrap{max-width:1200px;margin:auto;padding:0 20px}
header{position:sticky;top:0;z-index:5;background:var(--blue);color:#fff}
header .wrap{display:flex;flex-wrap:wrap;align-items:center;gap:12px 24px;padding-block:14px}
.brand{font-size:26px;font-weight:800}
#search{flex:1;min-width:180px;padding:10px 18px;border:0;border-radius:99px;background:#fff;color:#101a3a}
nav{display:flex;gap:18px}
.btn{padding:11px 22px;border-radius:99px;font-weight:600;background:var(--blue);color:#fff}
.yellow{background:var(--yellow);color:#101a3a}
h1{font-size:clamp(40px,7vw,84px);line-height:1;letter-spacing:-.03em}
h2{font-size:32px;margin-bottom:18px}
.hero{padding-top:48px;padding-bottom:28px}
.hero p{color:var(--mute);max-width:50ch;margin-top:14px}
.chips{display:flex;gap:8px;overflow-x:auto;padding:4px 0 20px}
.chips button{white-space:nowrap;padding:8px 18px;border-radius:99px;border:1.5px solid var(--line);background:var(--card)}
.chips button[aria-pressed=true]{background:var(--ink);color:var(--bg);border-color:var(--ink)}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(220px,1fr));gap:28px 18px}
.item{display:flex;flex-direction:column;gap:6px}
.pic{position:relative;aspect-ratio:4/5;background:var(--line);border-radius:18px;overflow:hidden}
.pic img,.deal img{width:100%;height:100%;object-fit:cover}
.tag{position:absolute;left:10px;bottom:10px;padding:2px 12px;border-radius:99px;font-weight:600;font-size:13px}
.wish{position:absolute;right:10px;top:10px;width:38px;height:38px;border-radius:50%;background:#fff;color:#101a3a;font-size:20px}
.wish[aria-pressed=true]{background:var(--yellow)}
.row{display:flex;justify-content:space-between;align-items:center;gap:8px}
s,small{color:var(--mute);font-size:14px}
.deal{display:grid;grid-template-columns:1fr 1fr;background:var(--yellow);color:#101a3a;border-radius:24px;overflow:hidden;margin-top:64px}
.deal>div{padding:36px}
.deal img{min-height:240px}
.deal s{color:#101a3a}
.price{font-size:44px;font-weight:800}
#timer{font-size:28px;font-weight:600;font-variant-numeric:tabular-nums;margin:8px 0 18px}
section{scroll-margin-top:130px}
.block{margin-top:64px}
.quotes{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:18px}
.quotes figure{background:var(--card);padding:22px;border-radius:18px}
.quotes figcaption{margin-top:12px;color:var(--mute);font-size:14px}
form{display:flex;flex-wrap:wrap;gap:10px}
form input{flex:1;min-width:220px;padding:11px 18px;border-radius:99px;border:1.5px solid var(--line);background:var(--card)}
footer{margin-top:64px;border-top:1px solid var(--line);padding:24px 0;color:var(--mute)}
dialog{margin:0 0 0 auto;height:100%;max-height:100%;width:min(400px,100%);border:0;padding:22px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0008}
.line{display:flex;justify-content:space-between;gap:10px;padding:12px 0;border-bottom:1px solid var(--line)}
@media(max-width:700px){.deal{grid-template-columns:1fr}.grid{grid-template-columns:1fr 1fr;gap:22px 10px}nav{display:none}.item .btn{padding:8px 14px}}
@media(prefers-reduced-motion:reduce){html{scroll-behavior:auto}}
</style>
</head>
<body>
<header><div class="wrap">
  <a class="brand" href="#">NexusShop</a>
  <input id="search" type="search" placeholder="Search products" aria-label="Search products">
  <nav><a href="#shop">Shop</a><a href="#deal">Deal</a><a href="#reviews">Reviews</a></nav>
  <button class="btn yellow" id="openCart">Cart (<span id="count">0</span>)</button>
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
