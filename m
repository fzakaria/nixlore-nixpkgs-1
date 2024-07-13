From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Sat, 13 Jul 2024 23:14:09 +0000
Message-ID: <325656.rc1676971076@nixpkgs.nixlore.dev>
In-Reply-To: <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev> <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#discussion_r1676971076
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "dwlb";
> +  version = "0-unstable-2024-05-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "kolunmi";
> +    repo = pname;
> +    rev = "0daa1c1fdd82c4d790e477bf171e23ca2fdfa0cb";
> +    sha256 = "sha256-Bu20IqRwBP1WRBgbcEQU4Q2BZ2FBnVaySOTsCn0iSSE=";

use `hash` over `sha256`
