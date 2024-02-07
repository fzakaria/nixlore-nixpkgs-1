From: "lub-dub" <lub-dub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding HTcondor 23.3.0 and scitoken-cpp 1.1.0
Date: Wed, 07 Feb 2024 20:13:29 +0000
Message-ID: <287034.rc1482029474@nixpkgs.nixlore.dev>
In-Reply-To: <287034.rc1482020547@nixpkgs.nixlore.dev>
References: <287034@nixpkgs.nixlore.dev> <287034.rc1482020547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287034#discussion_r1482029474
X-GitHub-Login: lub-dub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htcondor/package.nix b/pkgs/by-name/ht/htcondor/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    munge
> +    voms
> +    perl
> +    scitoken-cpp
> +  ];
> +
> +
> +  cmakeFlags = [ "-DSYSTEM_NAME=NixOS" "-DWITH_PYTHON_BINDINGS=false" ];

Why specificity the NO_PHONE_HOME, i don't see this in any of the cmake files of this project nor in the cmake docs it self? I do see it in the git history of the project but this phone home feature has been removed a while ago.
