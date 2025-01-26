From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.straight: init at 0-unstable-2024-10-06
Date: Sun, 26 Jan 2025 19:28:37 +0000
Message-ID: <377062.rc1929856621@nixpkgs.nixlore.dev>
In-Reply-To: <377062.patch.bde4e0bd6907@nixpkgs.nixlore.dev>
References: <377062@nixpkgs.nixlore.dev> <377062.patch.bde4e0bd6907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377062#discussion_r1929856621
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +  lib,
> +}:
> +
> +melpaBuild {
> +  pname = "straight";
> +  version = "0-unstable-2025-01-25";

```suggestion
  version = "0-unstable-2024-10-06";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
