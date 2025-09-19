From: "elpdt852" <elpdt852@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-snapshotter: init at 0.2.0
Date: Fri, 19 Sep 2025 13:00:10 +0000
Message-ID: <289682.rc2362810410@nixpkgs.nixlore.dev>
In-Reply-To: <289682.rc2355059805@nixpkgs.nixlore.dev>
References: <289682@nixpkgs.nixlore.dev> <289682.rc2355059805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289682#discussion_r2362810410
X-GitHub-Login: elpdt852
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-snapshotter/package.nix b/pkgs/by-name/ni/nix-snapshotter/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pdtpartners";
> +    repo = "nix-snapshotter";
> +    rev = "v${version}";
> +    hash = "sha256-hQ2b9Yx8g8okVWGo/iuvY2sR6FWI8iKp74m4gdXeueI=";
> +  };
> +
> +  nix-snapshotter-lib = callPackage "${src}/package.nix" {};

Apologies! Fix here: https://github.com/NixOS/nixpkgs/pull/444336/files
