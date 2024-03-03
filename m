From: "elisesouche" <elisesouche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makehuman: init at 1.2.0
Date: Sun, 03 Mar 2024 12:46:21 +0000
Message-ID: <292827.rc1510257803@nixpkgs.nixlore.dev>
In-Reply-To: <292827.rc1510222828@nixpkgs.nixlore.dev>
References: <292827@nixpkgs.nixlore.dev> <292827.rc1510222828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292827#discussion_r1510257803
X-GitHub-Login: elisesouche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/makehuman/default.nix b/pkgs/applications/misc/makehuman/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  preFixup = ''
> +    wrapQtApp $out/bin/makehuman
> +  '';
> +
> +  meta = with lib; {

Done!
