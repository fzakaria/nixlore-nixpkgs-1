From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sword: 1.8.1 -> 1.9.0
Date: Fri, 17 May 2024 12:39:03 +0000
Message-ID: <312310.rc1604934170@nixpkgs.nixlore.dev>
In-Reply-To: <312310.rc1604251423@nixpkgs.nixlore.dev>
References: <312310@nixpkgs.nixlore.dev> <312310.rc1604251423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312310#discussion_r1604934170
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -1,32 +1,53 @@
> [...]
>    pname = "sword";
> -  version = "1.8.1";
> +  version = "1.9.0";
>  
>    src = fetchurl {
> -    url = "https://www.crosswire.org/ftpmirror/pub/sword/source/v1.8/${pname}-${version}.tar.gz";
> -    sha256 = "14syphc47g6svkbg018nrsgq4z6hid1zydax243g8dx747vsi6nf";
> +    url = "https://www.crosswire.org/ftpmirror/pub/sword/source/v${lib.versions.majorMinor finalAttrs.version}/sword-${finalAttrs.version}.tar.gz";

Hum, it looks a bit harder.

http://www.crosswire.org/sword/develop/index.jsp

They use their own SVN repo instead.
