From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Wed, 11 Sep 2024 09:16:53 +0000
Message-ID: <340606.rc1753744204@nixpkgs.nixlore.dev>
In-Reply-To: <340606.rc1753668712@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.rc1753668712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1753744204
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    kpackage
> +    zip
> +    kwin
> +  ];
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +    sed -i 's/7z a -tzip/zip -r/g' Makefile

done
