From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.opensprinkler-card: init at 1.13
Date: Mon, 21 Jul 2025 16:59:05 +0000
Message-ID: <424423.rc2219758515@nixpkgs.nixlore.dev>
In-Reply-To: <424423.rc2201834393@nixpkgs.nixlore.dev>
References: <424423@nixpkgs.nixlore.dev> <424423.rc2201834393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424423#discussion_r2219758515
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +let
> +  # Upstream does not version control a lockfile:
> +  # <https://github.com/rianadon/opensprinkler-card/issues/25>
> +  # This lockfile comes from <https://github.com/rianadon/opensprinkler-card/pull/26>
> +  packageLockJson = fetchurl {
> +    url = "https://raw.githubusercontent.com/rianadon/opensprinkler-card/be4424d92b6edbda2418ecb7462dc4c3fb8b5d13/package-lock.json";
> +    hash = "sha256-sEH9D5g9WQ6+qDGYGCAXteeylBJLb4XVgTMPCUAY5qo=";
> +  };

I got a response from upstream about committing their lockfile. I've marked this PR as draft until they cut a release with the change. See https://github.com/rianadon/opensprinkler-card/issues/25
