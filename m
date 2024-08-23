From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drop roblox clients
Date: Fri, 23 Aug 2024 13:26:53 +0000
Message-ID: <336748.rc1728976429@nixpkgs.nixlore.dev>
In-Reply-To: <336748.patch.97464b21a242@nixpkgs.nixlore.dev>
References: <336748@nixpkgs.nixlore.dev> <336748.patch.97464b21a242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336748#discussion_r1728976429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -605,6 +605,7 @@ mapAliases ({
>    gradle_5 = throw "gradle_5 has been removed because it's no longer being updated"; # Added 2023-01-17
>    grafana_reporter = grafana-reporter; # Added 2024-06-09
>    gr-ais = throw "'gr-ais' has been renamed to/replaced by 'gnuradio3_7.pkgs.ais'"; # Converted to throw 2023-09-10
> +  grapefruit = throw "'grapefruit' was removed due to being blocked by Roblox, rendering the package ineffective"; # Added 2024-08-23

```suggestion
  grapefruit = throw "'grapefruit' was removed due to being blocked by Roblox, rendering the package useless"; # Added 2024-08-23
```
