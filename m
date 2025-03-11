From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-color-output: init at 2.5.1
Date: Tue, 11 Mar 2025 13:38:17 +0000
Message-ID: <384824.rc1989299627@nixpkgs.nixlore.dev>
In-Reply-To: <384824.patch.3093de2c6ad2@nixpkgs.nixlore.dev>
References: <384824@nixpkgs.nixlore.dev> <384824.patch.3093de2c6ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384824#discussion_r1989299627
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-color-output/package.nix b/pkgs/by-name/do/docker-color-output/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "devemio";
> +    repo = pname;
> +    rev = "${version}";
> +    hash = "sha256-rnCZ+6t6iOiLBynp1EPshO+/otAdtu8yy1FqFkYB07w=";
> +  };
> +
> +  vendorHash = null;

This should be initialized with a proper hash.
