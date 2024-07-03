From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] talecast: init at 0.1.39
Date: Wed, 03 Jul 2024 16:08:13 +0000
Message-ID: <321113.rc1664441183@nixpkgs.nixlore.dev>
In-Reply-To: <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev> <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113#discussion_r1664441183
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.1.39-unstable-2024-05-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "TBS1996";
> +    repo = "talecast";
> +    rev = "816e11dcc5eafbe54d2ecd4bc525a46f88a3e154";
> +    hash = "sha256-sR0wyzAwTTwO+HHly4I0JJ5HwxJUD1yGdKl9LqEbnI0=";
> +  };

```suggestion
  src = fetchCrate {
    inherit pname version;
    hash = "sha256-RwB+X+i3CEcTyKac81he9/cT2aQ4M7AqgqSDBEvhFJU=";
  };
```
