From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: init at 0-unstable-2025-01-25
Date: Sun, 26 Jan 2025 16:52:19 +0000
Message-ID: <377021.rc1929819008@nixpkgs.nixlore.dev>
In-Reply-To: <377021.patch.51d8894fbc3d@nixpkgs.nixlore.dev>
References: <377021@nixpkgs.nixlore.dev> <377021.patch.51d8894fbc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377021#discussion_r1929819008
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "progfolio";
> +    repo = "elpaca";
> +    rev = "db2fd7258ff69fe2d100888cb8d92cf3bf94d465";
> +    hash = "sha256-SseY0iU3D3cloKZy6xPp8QT0H1Cu2uGiiVG6rXq/UHg=";
> +  };
> +
> +  packageRequires = [ git ];
> +

An update script makes our bot update this package for you.
```suggestion
  passthru.updateScript = unstableGitUpdater { };
```
