From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Tue, 09 Jul 2024 09:33:15 +0000
Message-ID: <323161.rc1670132201@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1665311077@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1665311077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1670132201
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -353,6 +353,7 @@ rec {
>  
>    wasi32 = {
>      config = "wasm32-unknown-wasi";
> +    rustc.config = "wasm32-wasi";

… and 1.78 on master
