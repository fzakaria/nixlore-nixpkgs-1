From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Mon, 17 Jun 2024 07:25:01 +0000
Message-ID: <310617.rc1642308996@nixpkgs.nixlore.dev>
In-Reply-To: <310617.rc1641609284@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.rc1641609284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1642308996
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/babeltrace/default.nix b/pkgs/development/tools/misc/babeltrace/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {

Here we could replace `rec` and `version` with `finalAttrs`, but it doesn't help much, because we would need to override the whole `src` due to `hash` change. Or am I missing something?
