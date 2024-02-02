From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] autobrr: add package/module/test for autobrr
Date: Fri, 02 Feb 2024 16:08:07 +0000
Message-ID: <283389.rc1476253668@nixpkgs.nixlore.dev>
In-Reply-To: <283389.r1859601841@nixpkgs.nixlore.dev>
References: <283389@nixpkgs.nixlore.dev> <283389.r1859601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283389#discussion_r1476253668
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -0,0 +1,106 @@
> [...]
> +      allowedTCPPorts = [ 7575 ];
> +    };
> +
> +    users.users = mkIf (cfg.user == "autobrr") {
> +      autobrr = {
> +        group = cfg.group;
> +        home = cfg.dataDir;
> +        uid = config.ids.uids.autobrr;

```suggestion
```
