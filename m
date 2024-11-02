From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tetrio-plus
Date: Sat, 02 Nov 2024 02:20:39 +0000
Message-ID: <352897.c2452805176@nixpkgs.nixlore.dev>
In-Reply-To: <352897@nixpkgs.nixlore.dev>
References: <352897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352897#issuecomment-2452805176
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man, I wonder if this wasn't caught because hydra still isn't building `tetrio-plus`, as it's marked unfree... we might have to add `tpsecore` to toplevel...

For the fix, we need to bump the version of `wasm-bindgen` in the rust project. Ideally, we'd ask upstream, but in the meantime, is there a way we can patch the version used?
