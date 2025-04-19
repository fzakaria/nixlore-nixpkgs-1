From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: drop
Date: Sat, 19 Apr 2025 21:25:34 +0000
Message-ID: <398731.rc2051583020@nixpkgs.nixlore.dev>
In-Reply-To: <398731.patch.3cfce1e9ff2d@nixpkgs.nixlore.dev>
References: <398731@nixpkgs.nixlore.dev> <398731.patch.3cfce1e9ff2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398731#discussion_r2051583020
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -290,6 +290,7 @@ mapAliases {
>    apacheKafka_3_6 = throw "apacheKafka_2_8 through _3_6 have been removed from nixpkgs as outdated"; # Added 2024-11-27
>    antimicroX = throw "'antimicroX' has been renamed to/replaced by 'antimicrox'"; # Converted to throw 2024-10-17
>    apacheAnt = ant; # Added 2024-11-28
> +  appimagekit = throw "appimagekit has been removed due to lack of upstream maintanance and failing to build"; # Added 2025-04-19

```suggestion
  appimagekit = throw "'appimagekit' has been removed as it was broken in nixpkgs and archived upstream"; # Added 2025-04-19
```
