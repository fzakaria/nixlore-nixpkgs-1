From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ren-find: init at 0-unstable-2024-01-11
Date: Mon, 11 Mar 2024 14:52:32 +0000
Message-ID: <294894.rc1519858356@nixpkgs.nixlore.dev>
In-Reply-To: <294894.rc1519190212@nixpkgs.nixlore.dev>
References: <294894@nixpkgs.nixlore.dev> <294894.rc1519190212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294894#discussion_r1519858356
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/ren-find/package.nix b/pkgs/by-name/re/ren-find/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "ren-find";
> +    rev = "50c40172e354caffee48932266edd7c7a76a20f";
> +    hash = "sha256-zVIt6Xp+Mvym6gySvHIZJt1QgzKVP/wbTGTubWk6kzI=";
> +  };
> +
> +  cargoHash = "sha256-pUy8850v4m9P5OuL15qxmDDQYYyae9HFXRbg3b4f3Lw=";
> +
> +  meta = with lib; {

It can, but only by changing or removing the `licenses` and `maintainers` entries below. As you likely know, [I'm on a quest](https://github.com/NixOS/nixpkgs/issues/208242#event-12062086940) against top-level `with`, but I have no quarrel with these `meta` entries. @SuperSandro2000 [says](https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1381792638):

> The problem is not when with is used in meta where it is very local and only covering a few lines. I am completely against changing those treewide.

... and I agree.
