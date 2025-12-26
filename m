From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dioxus-cli: new project uses wrong version of wasm-bindgen
Date: Fri, 26 Dec 2025 09:23:28 +0000
Message-ID: <365271.c3692545259@nixpkgs.nixlore.dev>
In-Reply-To: <365271@nixpkgs.nixlore.dev>
References: <365271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365271#issuecomment-3692545259
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we update the `buildInputs` of `dioxus-cli` in the packages? I'm hitting the same error when running `dx serve`

I think we could add it here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/dioxus-cli/package.nix#L40

cc: @xanderio
