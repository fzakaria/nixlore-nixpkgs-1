From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Fri, 04 Apr 2025 23:16:41 +0000
Message-ID: <391574.rc2029540414@nixpkgs.nixlore.dev>
In-Reply-To: <391574.rc2029049997@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.rc2029049997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2029540414
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -142,7 +142,7 @@ in
>            )
>          );
>          render = optionals cfg.hwRender [
> -          "drm"
> +          #          "drm"

ok
