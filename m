From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Wed, 11 Sep 2024 15:16:58 +0000
Message-ID: <340606.rc1754921174@nixpkgs.nixlore.dev>
In-Reply-To: <340606.rc1754199918@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.rc1754199918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1754921174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    kpackage
> +    zip
> +    kwin
> +  ];
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

It's fine. If we convince upstream until the next release to add one we take it, otherwise we just keep generating one ourselves.
