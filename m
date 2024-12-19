From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dioxus-cli: new project uses wrong version of wasm-bindgen
Date: Thu, 19 Dec 2024 21:22:48 +0000
Message-ID: <365271.c2555797247@nixpkgs.nixlore.dev>
In-Reply-To: <365271@nixpkgs.nixlore.dev>
References: <365271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365271#issuecomment-2555797247
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I think I understand now, trouble is that dioxus 0.6 links directly to wasm-bindgen 0.2.97 in rust:

https://github.com/DioxusLabs/dioxus/blob/v0.6/Cargo.lock#L14886-L14895

Looks like this is a dioxus issue, not a nixos issue.
