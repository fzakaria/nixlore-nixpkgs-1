From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Tue, 20 May 2025 09:38:38 +0000
Message-ID: <407981.rc2097505684@nixpkgs.nixlore.dev>
In-Reply-To: <407981.rc2097439578@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.rc2097439578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2097505684
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +        script = ''
> +          mkdir --parents -- ${
> +            lib.escapeShellArgs [
> +              cfg.settings.root
> +              (builtins.dirOf cfg.settings.database)
> +            ]
> +          }

Done.
