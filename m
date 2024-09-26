From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: 1.216.0 -> 1.217.0
Date: Thu, 26 Sep 2024 20:45:27 +0000
Message-ID: <341059.rc1777713713@nixpkgs.nixlore.dev>
In-Reply-To: <341059.patch.13911b147d84@nixpkgs.nixlore.dev>
References: <341059@nixpkgs.nixlore.dev> <341059.patch.13911b147d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341059#discussion_r1777713713
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wasm-tools/default.nix b/pkgs/tools/misc/wasm-tools/default.nix
> @@ -1,25 +1,28 @@
>  { lib
>  , rustPlatform
>  , fetchFromGitHub
> +, stdenv

unused parameter, otherwise LGTM.
