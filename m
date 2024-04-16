From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fgqcanvas: Init at 0.1
Date: Tue, 16 Apr 2024 16:45:11 +0000
Message-ID: <303714.rc1567673088@nixpkgs.nixlore.dev>
In-Reply-To: <303714.patch.c34da8426192@nixpkgs.nixlore.dev>
References: <303714@nixpkgs.nixlore.dev> <303714.patch.c34da8426192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303714#discussion_r1567673088
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fg/fgqcanvas/package.nix b/pkgs/by-name/fg/fgqcanvas/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +, pkgs
> +# Package dependencies
> +, libsForQt5
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fgqcanvas";
> +  version = "0.1";

how d'ya know it's that version? since it's in the flightgear repo, the git tags are from flightgear. if it doesn't actually have semantic versioning then it should be `unstable-<date-of-commit>`
