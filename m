From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 12 Aug 2025 13:36:35 +0000
Message-ID: <371092.rc2269871890@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2269813664@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2269813664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2269871890
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -241,7 +243,8 @@ let
>              (
>                isAndroid
>                || isGnu
> -              || isMusl # Linux (allows multiple libcs)
> +              || isMusl
> +              || isMlibc # Linux (allows multiple libcs)

Well, until I get around to adding Managarm or Ironclad as a target, mlibc in nixpkgs is pretty much Linux-only. Tho it does make sense to move it out of the linux comment
