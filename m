From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for FFmpeg 7, round 1
Date: Mon, 09 Sep 2024 18:06:52 +0000
Message-ID: <340640.rc1750711323@nixpkgs.nixlore.dev>
In-Reply-To: <340640.rc1749752368@nixpkgs.nixlore.dev>
References: <340640@nixpkgs.nixlore.dev> <340640.rc1749752368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340640#discussion_r1750711323
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
> @@ -7,18 +7,23 @@
>  
>  let
>    pname = "liquidsoap";
> -  version = "2.2.5";
> +  version = "2.3.x-unstable-2024-09-02";

In that case, I think 2.3-unstable... would be more appropriate.
