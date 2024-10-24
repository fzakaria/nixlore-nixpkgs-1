From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.distrax: fix type errors
Date: Thu, 24 Oct 2024 06:49:59 +0000
Message-ID: <300648.rc1814371097@nixpkgs.nixlore.dev>
In-Reply-To: <300648.patch.b3f127854de5@nixpkgs.nixlore.dev>
References: <300648@nixpkgs.nixlore.dev> <300648.patch.b3f127854de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300648#discussion_r1814371097
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
> @@ -75,6 +75,20 @@ buildPythonPackage rec {
> [...]
> +    "distrax/_src/distributions/mvn_full_covariance_test.py"
> +    "distrax/_src/distributions/mvn_tri_test.py"
> +    "distrax/_src/distributions/one_hot_categorical_test.py"
> +    "distrax/_src/distributions/softmax_test.py"
> +    "distrax/_src/utils/hmm_test.py"
>    ];
>  
>    meta = with lib; {

Would be good to remove `meta.broken = true` now
