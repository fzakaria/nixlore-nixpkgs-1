From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Wed, 11 Dec 2024 13:38:33 +0000
Message-ID: <360031.rc1880215417@nixpkgs.nixlore.dev>
In-Reply-To: <360031.rc1880187848@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.rc1880187848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1880215417
X-GitHub-Login: ShadowRZ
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

That would make the PR title much longer, due to PyCharm Community still on 2024.3 currently, I'll change it however.

Also I added `pycharm_maven_artefacts.json` so I can update PyCharm and IDEA at the same time without conflicts (due to IDEA 2024.3.1 had dependencies updates which are not applied to PyCharm side causing PyCharm build to fail)
