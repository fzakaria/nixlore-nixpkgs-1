From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.straight: init at 0-unstable-2024-10-06
Date: Sun, 26 Jan 2025 19:25:46 +0000
Message-ID: <377062.rc1929855844@nixpkgs.nixlore.dev>
In-Reply-To: <377062.patch.bde4e0bd6907@nixpkgs.nixlore.dev>
References: <377062@nixpkgs.nixlore.dev> <377062.patch.bde4e0bd6907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377062#discussion_r1929855844
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-3NPVLTn0ka0RvSLXW9gDKam3xajp62/mLupc8uyatzo=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/radian-software/straight.el";
> +    description = "Elisp package manager";

```suggestion
    description = "Next-generation, purely functional package manager for the Emacs hacker";
```
