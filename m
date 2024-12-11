From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Wed, 11 Dec 2024 13:19:44 +0000
Message-ID: <360031.rc1880187848@nixpkgs.nixlore.dev>
In-Reply-To: <360031.patch.931f75bf1d13@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.patch.931f75bf1d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1880187848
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

Nit: this buildver relates to 2024.3.1, so the commit message & PR title should reflect that :upside_down_face: 

Ideally the package version would also reflect that, but we have an underlying issue #304755 ...
_EDIT: I opened a PR to fix this: #364259_
