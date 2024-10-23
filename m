From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Wed, 23 Oct 2024 16:56:09 +0000
Message-ID: <337116.rc1813187374@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1812160680@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1812160680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1813187374
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  lib,
> +  fetchFromGitea,
> +  buildType ? "release",
> +  platform ? "linux",
> +  enableWayland ? true,
> +  enableXorg ? true,
> +  enableOpenGL ? true,
> +  enableVulkan ? true,

those were just left in after i tested support for those explicitly, but there is no reason we "need" them here.
