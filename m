From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hound: convert to use freeform type
Date: Wed, 26 Jun 2024 16:54:35 +0000
Message-ID: <322508.rc1655230426@nixpkgs.nixlore.dev>
In-Reply-To: <322508.patch.ccd042b9695d@nixpkgs.nixlore.dev>
References: <322508@nixpkgs.nixlore.dev> <322508.patch.ccd042b9695d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322508#discussion_r1655230426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
> @@ -46,22 +42,19 @@ in {
> [...]
> +            max-concurrent-indexers = 2;
> +            repos.nixpkgs.url = "https://www.github.com/NixOS/nixpkgs.git";
>            }
>          '';
> +        description = ''
> +          The full configuration of the Hound daemon. Note the dbpath
> +          should be an absolute path to a writable location on disk.
> +          See <https://github.com/hound-search/hound/blob/main/docs/config-options.md>.

```suggestion
          The full configuration of the Hound daemon.
          See the upstream documentation <https://github.com/hound-search/hound/blob/main/docs/config-options.md> for details.
          
          :::{.note}
          The `dbpath` should be an absolute path to a writable directory.
          :::
```
