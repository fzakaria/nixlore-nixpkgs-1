From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makehuman: init at 1.2.0
Date: Sun, 03 Mar 2024 09:27:03 +0000
Message-ID: <292827.rc1510222828@nixpkgs.nixlore.dev>
In-Reply-To: <292827.patch.b9b66cf3247d@nixpkgs.nixlore.dev>
References: <292827@nixpkgs.nixlore.dev> <292827.patch.b9b66cf3247d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292827#discussion_r1510222828
X-GitHub-Login: drupol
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

I would remove the `with lib;` and sort meta attributes alphabetically.
