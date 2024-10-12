From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-protocols: 1.37 -> 1.38
Date: Sat, 12 Oct 2024 20:09:35 +0000
Message-ID: <348117.rc1797770078@nixpkgs.nixlore.dev>
In-Reply-To: <348117.patch.05211ae9926e@nixpkgs.nixlore.dev>
References: <348117@nixpkgs.nixlore.dev> <348117.patch.05211ae9926e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348117#discussion_r1797770078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/protocols.nix b/pkgs/development/libraries/wayland/protocols.nix
> @@ -45,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
>      pkgConfigModules = [ "wayland-protocols" ];
>    };
>  
> +  passthru.updateScript = gitUpdater {

Shouldn't meta come after passthru? Also we could combine those 3 passthrus into one.
