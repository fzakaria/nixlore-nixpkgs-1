From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretalx: init 2023.1.3
Date: Tue, 30 Jan 2024 01:44:09 +0000
Message-ID: <280821.rc1470480181@nixpkgs.nixlore.dev>
In-Reply-To: <280821.rc1470342794@nixpkgs.nixlore.dev>
References: <280821@nixpkgs.nixlore.dev> <280821.rc1470342794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280821#discussion_r1470480181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,414 @@
> [...]
> +        "--max-requests=1200"
> +        "--max-requests-jitter=50"
> +        "--log-level=info"
> +      ];
> +      description = lib.mdDoc ''
> +        Extra arguments to pass to gunicorn.
> +      '';
> +      apply = lib.escapeShellArgs;

You're welcome.

Could be updated to `escapeSystemShellArgs`.
