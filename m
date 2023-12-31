From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 31 Dec 2023 07:00:14 +0000
Message-ID: <277814.rc1438836100@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1438769653@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1438769653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1438836100
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "CommonLibs";
> +    rev = "d3906931bb06ddf4194ff711a59e1dcff80fa82f";
> +    hash = "sha256-iLJJ95yJ+VjNPuk8fNEDvYBI0db0rcfJF12a9azGv1Y=";
> +  };
> +
> +  commonUtilsSrc = fetchFromGitHub {
> +    owner = "fabiobento512";
> +    name = "CommonUtils";

Please see the comment above.
