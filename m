From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 08 Aug 2025 12:21:11 +0000
Message-ID: <416148.rc2262829265@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2262829265
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,532 @@
> [...]
> +      enable = true;
> +      group = "fossorial";
> +      dataDir = "${cfg.dataDir}/config/traefik";
> +      staticConfigOptions = {
> +        api = {
> +          insecure = true;
> +          dashboard = true;
> +        };

```suggestion
```
A collaborative investigation on matrix has uncovered that this is no longer necessary, and the upstream defaults are incorrect.
