From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Sun, 16 Feb 2025 21:56:33 +0000
Message-ID: <357554.rc1957423637@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.d13074d50021@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.d13074d50021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r1957423637
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "entangled";
> +  version = "2.1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "entangled";
> +    repo = "entangled.py";
> +    rev = "v${version}";

tag
