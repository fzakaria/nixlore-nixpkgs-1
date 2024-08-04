From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Sun, 04 Aug 2024 23:06:32 +0000
Message-ID: <296424.rc1703412332@nixpkgs.nixlore.dev>
In-Reply-To: <296424.rc1703228654@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev> <296424.rc1703228654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#discussion_r1703412332
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    "fetch"
> +    "foreach"
> +    "geocode"
> +    "polars"
> +    "python"
> +    "self_update"
> +    "to"
> +  ];

Some feature prevented a successful build on Darwin. Not entirely sure why. My goal there was to get something that builds and mostly works but I haven't tested on that platform since the initial PR. I'm fine with simplifying this to a single set of features and fixing the compatibility issue later.

Removing polars, python, and self_update all make sense to me.
