From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: 3.2.7 -> 3.3.0
Date: Fri, 07 Mar 2025 00:20:18 +0000
Message-ID: <387752.rc1984225424@nixpkgs.nixlore.dev>
In-Reply-To: <387752.patch.ccfa640cc5a3@nixpkgs.nixlore.dev>
References: <387752@nixpkgs.nixlore.dev> <387752.patch.ccfa640cc5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387752#discussion_r1984225424
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
> @@ -76,42 +76,42 @@ let
> [...]
>          rev = "e55a15c20551f36242fd6368df099a99de71d43a";
>          hash = "sha256-vj6TMMT8mp7ciLa5nzVAhMWPcAHXq+ZwHlWsRA3uCmg=";
>        };
>  
>        installPhase = ''
>          mkdir -p $out/include/tmd
> -        cp ${name}/include/tmd/${name}.h $out/include/tmd/
> +        cp ${finalAttrs.name}/include/tmd/${finalAttrs.name}.h $out/include/tmd/

Same here, should be hardcoded.
