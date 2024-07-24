From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove maintainer goibhniu
Date: Wed, 24 Jul 2024 10:27:52 +0000
Message-ID: <329612.rc1689535717@nixpkgs.nixlore.dev>
In-Reply-To: <329612.patch.90fbf71333e3@nixpkgs.nixlore.dev>
References: <329612@nixpkgs.nixlore.dev> <329612.patch.90fbf71333e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329612#discussion_r1689535717
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
> @@ -52,6 +52,6 @@ mkDerivation rec {
>      homepage = "https://lmms.io";
>      license = licenses.gpl2Plus;
>      platforms = [ "x86_64-linux" "i686-linux" ];
> -    maintainers = with maintainers; [ goibhniu ];
> +    maintainers = with maintainers; [ yana ];

Of-borg can't find a maintainer under the name yana
```suggestion
    maintainers = with maintainers; [  ];
```
