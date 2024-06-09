From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 6.0.1.24 -> 6.0.3.4, switch to generic upstream variant to support Monitoring Plugin
Date: Sun, 09 Jun 2024 14:05:33 +0000
Message-ID: <318403.rc1632308589@nixpkgs.nixlore.dev>
In-Reply-To: <318403.rc1632214055@nixpkgs.nixlore.dev>
References: <318403@nixpkgs.nixlore.dev> <318403.rc1632214055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318403#discussion_r1632308589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
> @@ -2,18 +2,18 @@
>  
>  buildNpmPackage rec {
>    pname = "asf-ui";
> -  version = "f70253c96e76fff5c5537c7be57a57de4e273eb8";
> +  version = "78188871dfce90fb04096e9fd0b6ce2411312dae";

That's auto generated via the update script and the endpoint we are using doesn't contain that information https://github.com/NixOS/nixpkgs/blob/e64cfbbf9957eba0711a02528311f2a1d75fd384/pkgs/applications/misc/ArchiSteamFarm/web-ui/update.sh#L6 and I am a bit to lazy right now to do an additional API call to get the commit with the date and convert that. We can just download the latest version, because they don't need to be compatible per say. We could download the submodule instead but that breaks more easy.
