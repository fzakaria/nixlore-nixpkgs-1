From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 7.1.6a -> 7.1.8
Date: Thu, 01 May 2025 17:02:23 +0000
Message-ID: <400278.rc2070522709@nixpkgs.nixlore.dev>
In-Reply-To: <400278.rc2056199850@nixpkgs.nixlore.dev>
References: <400278@nixpkgs.nixlore.dev> <400278.rc2056199850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400278#discussion_r2070522709
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -74,9 +74,9 @@ let
> [...]
> -  virtualboxVersion = "7.1.6";
> -  virtualboxSubVersion = "a";
> -  virtualboxSha256 = "5a7b13066ec71990af0cc00a5eea9c7ec3c71ca5ed99bb549c85494ce2ea395d";
> +  virtualboxVersion = "7.1.8";
> +  virtualboxSubVersion = "";
> +  virtualboxSha256 = "3f7132c55ac6c5f50585bfaa115d29e30b47ccf535cb0a12ff50214ddae2f63d";
>  
>    kvmPatchVersion = "20250207";

Pushed the change to re-use the 7.1.6 patch for `virtualboxKvm` so we do not break it.
