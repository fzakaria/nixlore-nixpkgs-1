From: "theneosloth" <theneosloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Fri, 01 Nov 2024 19:23:34 +0000
Message-ID: <352558.rc1826212194@nixpkgs.nixlore.dev>
In-Reply-To: <352558.rc1825742639@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.rc1825742639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1826212194
X-GitHub-Login: theneosloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "jimlib";
> +  version = "0.16.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "dbohdan";
> +    repo = "jimlib";
> +    rev = "v${version}";
> +    sha256 = "sha256-a7Su/JByGLgnYBCRbP9z9CunTIYTwAisWuQafZWYgYo=";

Updated and rebased with the accurate version name. Thank you for the help and the patience 😄
