From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Mon, 07 Jul 2025 13:37:04 +0000
Message-ID: <416165.rc2190137367@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2190137367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,609 @@
> [...]
> +                description = ''
> +                  Address for the Web UI to listen on for incoming connections.
> +                '';
> +                default = "127.0.0.1";
> +                example = "0.0.0.0";
> +              };
> +              port = mkOption {
> +                type = types.int;

```suggestion
                type = types.port;
```
