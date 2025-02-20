From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lintspec: init at 0.2.0
Date: Thu, 20 Feb 2025 12:24:02 +0000
Message-ID: <383585.rc1963472567@nixpkgs.nixlore.dev>
In-Reply-To: <383585.patch.0ce84d6fc32d@nixpkgs.nixlore.dev>
References: <383585@nixpkgs.nixlore.dev> <383585.patch.0ce84d6fc32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383585#discussion_r1963472567
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lintspec/package.nix b/pkgs/by-name/li/lintspec/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lintspec";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "beeb";
> +    repo = pname;

Thanks for all the comments, will fix
