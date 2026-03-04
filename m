From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Wed, 04 Mar 2026 17:06:27 +0000
Message-ID: <384728.rc2884999899@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2867957100@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2867957100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2884999899
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "xash3d-fwgs";
> +  version = "0-unstable-2026-02-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "FWGS";
> +    repo = "xash3d-fwgs";
> +    fetchSubmodules = true;

Yeah, that's working. Thanks!
I also tried to replace `libbacktrace` with nix one, but the compilation was failed. So `libbacktrace` is still vendored
