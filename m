From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: reorganize everything, use common updater scripts, actually update
Date: Fri, 29 Dec 2023 20:31:48 +0000
Message-ID: <277526.rc1438403112@nixpkgs.nixlore.dev>
In-Reply-To: <277526.patch.619c4b605e26@nixpkgs.nixlore.dev>
References: <277526@nixpkgs.nixlore.dev> <277526.patch.619c4b605e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277526#discussion_r1438403112
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/mainline.nix b/pkgs/applications/emulators/yuzu/mainline.nix
> @@ -120,6 +121,8 @@ in stdenv.mkDerivation {
>      "-DENABLE_QT_TRANSLATION=ON"
>  
>      # use system libraries
> +    # NB: "external" here means "from the externals/ directory in the source",
> +    # so "off" means "use system"

That's impressively misleading. Thanks for documenting!
