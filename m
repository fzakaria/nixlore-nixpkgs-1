From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftitle: init at 0.11
Date: Wed, 19 Jun 2024 08:55:35 +0000
Message-ID: <278823.rc1645727863@nixpkgs.nixlore.dev>
In-Reply-To: <278823.patch.e795e679be79@nixpkgs.nixlore.dev>
References: <278823@nixpkgs.nixlore.dev> <278823.patch.e795e679be79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278823#discussion_r1645727863
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftitle/package.nix b/pkgs/by-name/pd/pdftitle/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "metebalci";
> +    repo = "pdftitle";
> +    rev = "v${version}";
> +    hash = "sha256-kj1pJpyWRgEaAADF6YqzdD8QnJ6iu0eXFMR4NGM4/+Y=";
> +  };
> +
> +  pyproject = true;

Better to put this under version (just convention)
