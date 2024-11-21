From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Thu, 21 Nov 2024 20:58:14 +0000
Message-ID: <356873.rc1852888437@nixpkgs.nixlore.dev>
In-Reply-To: <356873.r2452710757@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.r2452710757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1852888437
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/default.nix b/pkgs/by-name/sl/slimevr/default.nix
> @@ -0,0 +1,217 @@
> [...]
> +    repo = "SlimeVR-Server";
> +    rev = "v${version}";
> +    hash = "sha256-XQDbP+LO/brpl7viSxuV3H4ALN0yIkj9lwr5eS1txNs=";
> +    # solarxr
> +    fetchSubmodules = true;
> +  };
> +
> +  sharedMeta = {

This should be in `passthru`
