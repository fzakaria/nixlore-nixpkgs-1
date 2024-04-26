From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1oom: 1.0 -> 1.8.1, added update script
Date: Fri, 26 Apr 2024 03:20:00 +0000
Message-ID: <306860.rc1580434518@nixpkgs.nixlore.dev>
In-Reply-To: <306860.patch.b691e327f252@nixpkgs.nixlore.dev>
References: <306860@nixpkgs.nixlore.dev> <306860.patch.b691e327f252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306860#discussion_r1580434518
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/1oom/default.nix b/pkgs/games/1oom/default.nix
> @@ -1,27 +1,31 @@
> [...]
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "f";
> +  };
> +
>    meta = with lib; {
>      homepage = "https://kilgoretroutmaskreplicant.gitlab.io/plain-html/";

It should be updated.
