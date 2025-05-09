From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fromager: init at 0.46.1; elfdeps: init at 0.2.0
Date: Fri, 09 May 2025 14:28:14 +0000
Message-ID: <405570.rc2081806647@nixpkgs.nixlore.dev>
In-Reply-To: <405570.patch.f54c283e96c0@nixpkgs.nixlore.dev>
References: <405570@nixpkgs.nixlore.dev> <405570.patch.f54c283e96c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405570#discussion_r2081806647
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-00AxStJpa7p2dbnXJBJCTT9c70koOl6OViiq8Pvsayg=";
> +  };
> +
> +  build-system = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.setuptools-scm
> +  ];

could use with; not necessary, though
