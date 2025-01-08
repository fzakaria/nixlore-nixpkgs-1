From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-cmd: init at 0.2a0
Date: Wed, 08 Jan 2025 11:32:10 +0000
Message-ID: <359379.rc1907042483@nixpkgs.nixlore.dev>
In-Reply-To: <359379@nixpkgs.nixlore.dev>
References: <359379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359379#discussion_r1907042483
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-cmd/package.nix b/pkgs/by-name/ll/llm-cmd/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "simonw";
> +    repo = "llm-cmd";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-RhwQEllpee/XP1p0nrgL4m+KjSZzf61J8l1jJGlg94E=";
> +  };
> +
> +  disabled = python3Packages.pythonOlder "3.8";
> +

```suggestion
```
This is up to you, but if the minimum version is that old, I would suggest to remove the `disabled` field entirely.
