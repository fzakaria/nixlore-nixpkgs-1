From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update octoprint plugins
Date: Mon, 05 Aug 2024 17:05:35 +0000
Message-ID: <319931.rc1704409753@nixpkgs.nixlore.dev>
In-Reply-To: <319931.patch.2483b8af3dc5@nixpkgs.nixlore.dev>
References: <319931@nixpkgs.nixlore.dev> <319931.patch.2483b8af3dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319931#discussion_r1704409753
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -367,6 +534,25 @@ in
> [...]
> +      owner = "jneilliii";
> +      repo = "OctoPrint-TimelapsePurger";
> +      rev = version;
> +      sha256 = "sha256-XS4m4KByScGTPfVE4kuRLw829gNE2CdM0RyhRqGGxyw=";
> +    };
> +
> +    meta = with lib; {
> +      description = "Automatically deletes timelapses that are older than configured timeframe.";

```suggestion
      description = "Automatically deletes timelapses that are older than configured timeframe";
```
