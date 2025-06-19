From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vobcopy: 1.2.0 -> 1.2.1; change upstream
Date: Thu, 19 Jun 2025 02:56:50 +0000
Message-ID: <416156.rc2155948497@nixpkgs.nixlore.dev>
In-Reply-To: <416156.patch.decbd775ab53@nixpkgs.nixlore.dev>
References: <416156@nixpkgs.nixlore.dev> <416156.patch.decbd775ab53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416156#discussion_r2155948497
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vobcopy/package.nix b/pkgs/by-name/vo/vobcopy/package.nix
> @@ -1,32 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +  autoreconfHook,
> +  gettext,
>    libdvdread,
>    libdvdcss,
>  }:
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
