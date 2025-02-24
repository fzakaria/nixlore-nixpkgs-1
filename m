From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Mon, 24 Feb 2025 20:53:05 +0000
Message-ID: <384838.rc1968403341@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1968350250@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1968350250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1968403341
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -12,6 +12,12 @@
>    },
>    libffi,
>    sqlite,
> +
> +  # Test deps
> +  curl,
> +  nodejs,

Yes, one test specifically was failing because of npm. Although that was before I decided to disable node tests, so I'll double-check if this can be dropped.
