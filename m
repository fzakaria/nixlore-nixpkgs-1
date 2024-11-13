From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passbolt: init at 4.9.1
Date: Wed, 13 Nov 2024 19:14:09 +0000
Message-ID: <288856.rc1841028156@nixpkgs.nixlore.dev>
In-Reply-To: <288856.rc1770692456@nixpkgs.nixlore.dev>
References: <288856@nixpkgs.nixlore.dev> <288856.rc1770692456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288856#discussion_r1841028156
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passbolt/package.nix b/pkgs/by-name/pa/passbolt/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +php,
> +dataDir ? "/var/lib/passbolt",
> +runtimeDir ? "/run/passbolt"
> +}:
> +
> +php.buildComposerProject (finalAttrs: {
> +  pname = "passbolt_api";
> +  version = "4.5.2";

It does work with 4.9.1, despite the warning I had before, will bump the version, however I'm very busy at the moment, I won't be able to finish this PR, but I may work on it slowly but surely towards something at some point, I guess
