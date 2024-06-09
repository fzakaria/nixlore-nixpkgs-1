From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 6.0.1.24 -> 6.0.3.4, switch to generic upstream variant to support Monitoring Plugin
Date: Sun, 09 Jun 2024 08:58:01 +0000
Message-ID: <318403.rc1632214055@nixpkgs.nixlore.dev>
In-Reply-To: <318403.patch.e64cfbbf9957@nixpkgs.nixlore.dev>
References: <318403@nixpkgs.nixlore.dev> <318403.patch.e64cfbbf9957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318403#discussion_r1632214055
X-GitHub-Login: Scrumplex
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

Wouldn't an unstable version make more sense here?
```suggestion
  version = "0-unstable-2024-05-31";
```
