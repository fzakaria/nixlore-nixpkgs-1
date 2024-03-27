From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider: set `meta.mainProgram` and `ozone` platform hints
Date: Wed, 27 Mar 2024 08:28:39 +0000
Message-ID: <287462.rc1540658723@nixpkgs.nixlore.dev>
In-Reply-To: <287462.patch.fb0d5157280d@nixpkgs.nixlore.dev>
References: <287462@nixpkgs.nixlore.dev> <287462.patch.fb0d5157280d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287462#discussion_r1540658723
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
> @@ -26,5 +30,6 @@ appimageTools.wrapType2 rec {
>      license = licenses.agpl3;
>      maintainers = [ maintainers.cigrainger ];
>      platforms = [ "x86_64-linux" ];
> +    mainProgram = "cider";

Notice how `meta` attributes are sorted. They are _usually_ (not all the time) sorted alphabetically, can you please keep this order when adding `mainProgram` ?
