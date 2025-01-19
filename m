From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatprints: init at 1.1.4
Date: Sun, 19 Jan 2025 15:49:21 +0000
Message-ID: <373546.rc1921582914@nixpkgs.nixlore.dev>
In-Reply-To: <373546.rc1921534413@nixpkgs.nixlore.dev>
References: <373546@nixpkgs.nixlore.dev> <373546.rc1921534413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373546#discussion_r1921582914
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beatprints/default.nix b/pkgs/development/python-modules/beatprints/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    requests
> +    pylette
> +    lrclibapi
> +    fonttools
> +    questionary
> +    rich
> +    toml
> +    pillow_10_4_0

Wokey, I did the same as the required PR #373544 . I tried to use `substituteInPlace` for the `pillow` version. It seems to work well (CLI and lib).
