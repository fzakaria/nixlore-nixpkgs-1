From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Thu, 19 Sep 2024 20:46:12 +0000
Message-ID: <340054.rc1767570552@nixpkgs.nixlore.dev>
In-Reply-To: <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1767570552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -138,113 +170,109 @@ in {
> [...]
> +                write_ahead_log = lib.mkOption {
> +                  type = lib.types.bool;
> +                  default = true;
> +                  description = ''
> +                    Enable WAL mode for SQLite. This is recommended for production environments.
> +                    https://www.sqlite.org/wal.html
> +                  '';
> +                  example = true;

```suggestion
                  example = false;
```
