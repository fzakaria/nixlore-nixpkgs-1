From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311 packages for stable diffusion
Date: Fri, 19 Apr 2024 15:48:41 +0000
Message-ID: <305326.rc1572576969@nixpkgs.nixlore.dev>
In-Reply-To: <305326.patch.796da79805b6@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev> <305326.patch.796da79805b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326#discussion_r1572576969
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kiui/default.nix b/pkgs/development/python-modules/kiui/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.2.7";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "ashawkey";
> +    repo = "kiuikit";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-ubxi7Ri+VYG0cCrKtgzAp7g8JG74i3SAo7no7CYjNVk="; # SHA256 hash of the source

```suggestion
    hash = "sha256-ubxi7Ri+VYG0cCrKtgzAp7g8JG74i3SAo7no7CYjNVk=";
```
