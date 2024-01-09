From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libewf-legacy: init at 20140814
Date: Tue, 09 Jan 2024 20:42:32 +0000
Message-ID: <278342.rc1446593746@nixpkgs.nixlore.dev>
In-Reply-To: <278342.rc1445928230@nixpkgs.nixlore.dev>
References: <278342@nixpkgs.nixlore.dev> <278342.rc1445928230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278342#discussion_r1446593746
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libewf-legacy/default.nix b/pkgs/development/libraries/libewf-legacy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "20140814";
> +  pname = "libewf-ewf";
> +
> +  src = fetchurl {
> +    url = "https://github.com/libyal/libewf-legacy/releases/download/${version}/libewf-${version}.tar.gz";

I followed the same "style" of [libewf](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libewf/default.nix) file.
