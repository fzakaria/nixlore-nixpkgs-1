From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simplenote: init at version 2.22.2
Date: Fri, 20 Jun 2025 20:57:55 +0000
Message-ID: <373955.rc2159657565@nixpkgs.nixlore.dev>
In-Reply-To: <373955.rc2034496889@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev> <373955.rc2034496889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955#discussion_r2159657565
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      icon = "simplenote";
> +      description = "The simplest way to keep notes";
> +    }
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Don't use pname. It breaks when overriding packages.
