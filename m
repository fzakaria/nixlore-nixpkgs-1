From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: init at v0.3.0
Date: Wed, 16 Apr 2025 21:47:33 +0000
Message-ID: <399316.rc2047815402@nixpkgs.nixlore.dev>
In-Reply-To: <399316.rc2047782292@nixpkgs.nixlore.dev>
References: <399316@nixpkgs.nixlore.dev> <399316.rc2047782292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399316#discussion_r2047815402
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "wrkflw";
> +  version = "unstable-2024-01-19";
> +
> +  src = fetchFromGitHub {
> +    owner = "bahdotsh";
> +    repo = "wrkflw";
> +    rev = "main";

Thanks for the suggestions, I already made the changes.  Could you review it again?
