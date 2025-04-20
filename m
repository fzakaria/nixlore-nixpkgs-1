From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-lsp: modernize
Date: Sun, 20 Apr 2025 16:36:51 +0000
Message-ID: <400263.rc2051762001@nixpkgs.nixlore.dev>
In-Reply-To: <400263.rc2051722577@nixpkgs.nixlore.dev>
References: <400263@nixpkgs.nixlore.dev> <400263.rc2051722577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400263#discussion_r2051762001
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
> @@ -10,16 +10,9 @@
> [...]
> -  libiconv,
> -  OpenGL,
> +  versionCheckHook,
> +  nix-update-script,
>  }:
> -
>  let
>    rpathLibs =

not sure what you mean, moving the let in inside the finalAttrs won't make it any easier to override
