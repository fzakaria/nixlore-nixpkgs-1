From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 04:48:28 +0000
Message-ID: <310617.rc1641609503@nixpkgs.nixlore.dev>
In-Reply-To: <310617.patch.0d7dc9e3fecf@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.patch.0d7dc9e3fecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1641609503
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/babeltrace/default.nix b/pkgs/development/tools/misc/babeltrace/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.efficios.com/babeltrace";
>      license = licenses.mit;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.bjornfor ];

Also, there is a common claim among Nixpkgs contributors that it is better to not use `with lib;` for the whole `meta` scope, and use `lib.licenses.`, `lib.platforms.` and `with lib.maintainers;` here - that also could be amended to the `nixfmt` commit of `babeltrace`.
