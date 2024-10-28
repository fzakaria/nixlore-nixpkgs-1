From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Mon, 28 Oct 2024 16:45:57 +0000
Message-ID: <318772.rc1819404982@nixpkgs.nixlore.dev>
In-Reply-To: <318772.rc1819260280@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev> <318772.rc1819260280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#discussion_r1819404982
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  kdePackages,
> +  libsForQt5,
> +
> +  # Could be either "5" or "6" for Qt 5 and 6 respectively.
> +  qtMajorVersion ? "6",

> do we really need to support qt5 at this point?

Depends on how many people still use Plasma 5 — in my experience, not a lot, but I could be wrong 🤷🏼‍♀️
