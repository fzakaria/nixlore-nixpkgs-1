From: "ToyVo" <ToyVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.3 -> 0.7.1
Date: Wed, 22 Oct 2025 13:01:46 +0000
Message-ID: <407060.r3365697885@nixpkgs.nixlore.dev>
In-Reply-To: <407060@nixpkgs.nixlore.dev>
References: <407060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407060#pullrequestreview-3365697885
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

recently tested this pr with optimizing the web bundle
```bash
nix shell github:nixos/nixpkgs?ref=pull/407060/head#dioxus-cli github:nixos/nixpkgs/nixos-unstable#wasm-bindgen-cli_0_2_104
dx build --package fullstack-hello-world-example --release
```
the example being built is here https://github.com/DioxusLabs/dioxus/tree/v0.7.0-rc.3/examples/07-fullstack/hello-world

Reviewed-by: ToyVo <ToyVo@users.noreply.github.com>
