From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Wed, 31 Jan 2024 11:54:27 +0000
Message-ID: <283768.rc1472717131@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.319b0605a056@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.319b0605a056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1472717131
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -711,6 +711,10 @@ mapAliases ({
>    ''; # Added 2023-10-13
>    nextcloud25Packages = throw "Nextcloud25 is EOL!"; # Added 2023-10-13
>    nagiosPluginsOfficial = monitoring-plugins;
> +  netmaker-full = throw ''
> +    Netmaker is not built from a monorepo for a while already, so *-full is not justified anymore.
> +    Use those instead: netmaker, nmctl, netclient, netmaker-ui.
> +  '';

```suggestion
  netmaker-full = throw ''netmaker-full was removed. Use the individual packages netmaker, nmctl, netclient, netmaker-ui instead.
  '';
```
