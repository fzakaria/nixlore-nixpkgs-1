From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: move nix.nixPath into nix.settings.nix-path
Date: Fri, 13 Dec 2024 13:48:45 +0000
Message-ID: <336545.rc1883964113@nixpkgs.nixlore.dev>
In-Reply-To: <336545.rc1730395693@nixpkgs.nixlore.dev>
References: <336545@nixpkgs.nixlore.dev> <336545.rc1730395693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336545#discussion_r1883964113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -221,6 +221,32 @@ in
> [...]
> +              '';
> +              description = ''
> +                The default Nix expression search path, used by the Nix
> +                evaluator to look up paths enclosed in angle brackets
> +                (e.g. `<nixpkgs>`).
> +              '';
> +            };
> +

Good catch. This makes the change actually quite small in the end.
