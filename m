From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Sun, 09 Feb 2025 03:47:32 +0000
Message-ID: <380046.rc1948000064@nixpkgs.nixlore.dev>
In-Reply-To: <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1948000064
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,110 @@
> [...]
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +        options = {
> +          repository-dir = mkOption {
> +            type = types.path;
> +            description = ''
> +              Where should routinator store it's rpki cache.

```suggestion
              The path where the collected RPKI data is stored.
```
