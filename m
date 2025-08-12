From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 12 Aug 2025 13:16:11 +0000
Message-ID: <371092.rc2269813664@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.817bb9b09291@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.817bb9b09291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2269813664
X-GitHub-Login: SuperSandro2000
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

The comment should probably stay at musl, right?
