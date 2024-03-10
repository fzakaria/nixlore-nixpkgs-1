From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 10 Mar 2024 22:23:49 +0000
Message-ID: <277814.rc1518996351@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1518993042@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1518993042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1518996351
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      rev = "d3906931bb06ddf4194ff711a59e1dcff80fa82f";
> +      hash = "sha256-iLJJ95yJ+VjNPuk8fNEDvYBI0db0rcfJF12a9azGv1Y=";
> +    })
> +    (fetchFromGitHub {
> +      owner = "fabiobento512";
> +      name = "CommonUtils";
> +      repo = "CommonUtils";
> +      rev = "53970984f6538d78350be1b9426032bcb5bcf818";

Latest `master` of all of those, according to the docs. Added a comment to make it clear.
