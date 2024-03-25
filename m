From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm: add updateScript
Date: Mon, 25 Mar 2024 17:55:03 +0000
Message-ID: <298803.rc1538011714@nixpkgs.nixlore.dev>
In-Reply-To: <298803.patch.3e426221d91b@nixpkgs.nixlore.dev>
References: <298803@nixpkgs.nixlore.dev> <298803.patch.3e426221d91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298803#discussion_r1538011714
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/default.nix b/pkgs/applications/window-managers/dwm/default.nix
> @@ -29,6 +32,12 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
>  
> +  passthru.updateScript = writeScript "update-dwm" ''

Can we use `gitUpdater`
