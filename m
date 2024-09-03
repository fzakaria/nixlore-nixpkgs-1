From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 03 Sep 2024 16:33:16 +0000
Message-ID: <335751.rc1742362028@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.328e517888f2@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.328e517888f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1742362028
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/insulator2/default.nix b/pkgs/applications/misc/insulator2/default.nix
> @@ -13,12 +12,14 @@
> [...]
> +, yarnConfigHook
>  , nodejs-slim
>  , cargo-tauri
>  , cargo
>  , rustPlatform
>  , rustc
> +, jq
> +, moreutils

this is for sponge, right?
