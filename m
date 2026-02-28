From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 28 Feb 2026 22:13:02 +0000
Message-ID: <384728.rc2867957100@nixpkgs.nixlore.dev>
In-Reply-To: <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2867957100
X-GitHub-Login: SuperSandro2000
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

Should we rm the libraries provided by us to make sure they are not used from the vendor?

I would see bzip2 at least.
