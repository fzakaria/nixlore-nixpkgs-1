From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dozenal: drop
Date: Sun, 06 Apr 2025 21:08:54 +0000
Message-ID: <394478.rc2030272051@nixpkgs.nixlore.dev>
In-Reply-To: <394478.patch.c5509bfafe44@nixpkgs.nixlore.dev>
References: <394478@nixpkgs.nixlore.dev> <394478.patch.c5509bfafe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394478#discussion_r2030272051
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -395,6 +395,7 @@ mapAliases {
>    dotnet-sdk_3 = throw "'dotnet-sdk_3' has been renamed to/replaced by 'dotnetCorePackages.sdk_3_1'"; # Converted to throw 2024-10-17
>    dotnet-sdk_5 = throw "'dotnet-sdk_5' has been renamed to/replaced by 'dotnetCorePackages.sdk_5_0'"; # Converted to throw 2024-10-17
>    downonspot = throw "'downonspot' was removed because upstream has been taken down by a cease and desist"; # Added 2025-01-25
> +  dozenal = throw "dozenal has been removed because it does not compile and provides minimal functionally"; # Added 2025-03-30

```suggestion
  dozenal = throw "dozenal has been removed because it does not compile and provides only minimal functionality"; # Added 2025-03-30
```
