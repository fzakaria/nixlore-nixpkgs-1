From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyright: repackage using buildNpmPackage
Date: Mon, 08 Apr 2024 21:37:37 +0000
Message-ID: <302680.rc1556453930@nixpkgs.nixlore.dev>
In-Reply-To: <302680@nixpkgs.nixlore.dev>
References: <302680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302680#discussion_r1556453930
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyright/package.json b/pkgs/by-name/py/pyright/package.json
> @@ -0,0 +1,49 @@
> [...]
> +        "fsevents": "~2.3.3"
> +    },
> +    "devDependencies": {
> +        "@types/node": "^17.0.45",
> +        "copy-webpack-plugin": "^11.0.0",
> +        "esbuild-loader": "^3.2.0",
> +        "glob": "^7.2.3",
> +        "jsonc-parser": "^3.2.1",

Are there any other ways to add these build deps without including updated package(-lock).json files?
