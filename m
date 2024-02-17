From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescm: init at 1.8.2
Date: Sat, 17 Feb 2024 20:38:24 +0000
Message-ID: <284235.rc1493400562@nixpkgs.nixlore.dev>
In-Reply-To: <284235.patch.e1c2599321c0@nixpkgs.nixlore.dev>
References: <284235@nixpkgs.nixlore.dev> <284235.patch.e1c2599321c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284235#discussion_r1493400562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    dontNpmBuild = true;
> +
> +    npmDeps = fetchNpmDeps {
> +      inherit src;
> +      hash = "sha256-rSm40Q9A5xfMQIsH6QQaCcemU9LnLmvGdLmII4nApsI=";
> +      postPatch = ''
> +        cp ${./package-lock.json} package-lock.json

Isn't this already in src?
