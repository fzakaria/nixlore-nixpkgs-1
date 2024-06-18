From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Tue, 18 Jun 2024 16:10:25 +0000
Message-ID: <310701.rc1644733730@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1605124568@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1605124568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1644733730
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "zotify-dev";
> +    repo = "zotify";
> +    # repository has no version tags
> +    rev = "5da27d32a1f522e80a3129c61f939b1934a0824a";
> +    hash = "sha256-KA+Q4sk+riaFTybRQ3aO5lgPg4ECZE6G+By+x2uP/VM=";
> +  };
> +
> +  build-system = [ python3Packages.setuptools ];

For reference about this dreadful splicing issue, yay!, the issues are

#211340 (python but general)
#204303 (top-level)
