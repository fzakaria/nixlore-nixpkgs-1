From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orion-rs: init at 0.17.10
Date: Mon, 14 Apr 2025 18:10:23 +0000
Message-ID: <398285.c2802501621@nixpkgs.nixlore.dev>
In-Reply-To: <398285@nixpkgs.nixlore.dev>
References: <398285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398285#issuecomment-2802501621
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, once again: what's the purpose of packaging a Rust library? It doesn't seem to have any C interfaces or anything that could be used outside of Rust ecosystem (which is already entirely handled by Cargo). This recipe just build the docs and some useless debug stuff.

And Nixpkgs is not Guix, where Rust libs have to be packaged.
