From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 17.0.1 -> 17.1.0
Date: Mon, 11 Dec 2023 09:42:56 +0000
Message-ID: <273427.rc1422202343@nixpkgs.nixlore.dev>
In-Reply-To: <273427.patch.525872310821@nixpkgs.nixlore.dev>
References: <273427@nixpkgs.nixlore.dev> <273427.patch.525872310821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273427#discussion_r1422202343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -12,20 +12,20 @@
> [...]
>      owner = "atuinsh";
>      repo = "atuin";
>      rev = "v${version}";
> -    hash = "sha256-HJRlZwvBra2D7TzVKvMWJ0Hf17QgIEcBDQEHhxdVLIM=";
> +    hash = "sha256-srFHVUZerxPmOQXVMoSgeLsylvILcOP7m62s4NCFDJE=";
>    };
>  
>    # TODO: unify this to one hash because updater do not support this

Can someone look into this TODO?
