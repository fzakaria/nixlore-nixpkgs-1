From: "tri-ler" <tri-ler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update octoprint plugins
Date: Mon, 05 Aug 2024 19:36:05 +0000
Message-ID: <319931.rc1704551954@nixpkgs.nixlore.dev>
In-Reply-To: <319931.rc1704409753@nixpkgs.nixlore.dev>
References: <319931@nixpkgs.nixlore.dev> <319931.rc1704409753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319931#discussion_r1704551954
X-GitHub-Login: tri-ler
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

Would like to keep it consistent with the other plugins, as well as keeping it the same as the official plugin's repo
