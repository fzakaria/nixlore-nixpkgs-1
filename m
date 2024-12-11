From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Wed, 11 Dec 2024 13:45:21 +0000
Message-ID: <360031.rc1880225532@nixpkgs.nixlore.dev>
In-Reply-To: <360031.rc1880187848@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.rc1880187848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1880225532
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
> @@ -3,21 +3,21 @@
>  
>  {
>    idea-community = callPackage ./build.nix {
> -    buildVer = "241.17890.1";
> +    buildVer = "243.22562.145";

Ah, if idea and pycharm are subtly different versions and that'd result in an unreasonable long commit/pr title, then simplifying is fine IMO.

I agree that this isn't a great commit message either :sweat_smile: 
```
jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-c...
...ommunity-src: 2024.1 -> 2024.3
```

Maybe this could either be split into two commits, or simplified back to what you had before?

As you prefer.
