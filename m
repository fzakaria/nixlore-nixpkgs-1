From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stalwart-mail.webadmin
Date: Sun, 03 Nov 2024 12:39:16 +0000
Message-ID: <352874.c2453413806@nixpkgs.nixlore.dev>
In-Reply-To: <352874@nixpkgs.nixlore.dev>
References: <352874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352874#issuecomment-2453413806
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so the problem is that `wasm-bindgen` crate, which the application uses and the `wasm-bindgen-cli` are required to be the exact same version. I'll create a PR to pin this for the webadmin derivation and will switch to trunk
