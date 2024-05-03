From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Fri, 03 May 2024 12:01:59 +0000
Message-ID: <306791.rc1589110615@nixpkgs.nixlore.dev>
In-Reply-To: <306791.rc1586648261@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev> <306791.rc1586648261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#discussion_r1589110615
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -23,12 +23,14 @@
>  , libvdpau
>  , llvmPackages
>  , lm_sensors
> +, mesa

Yes, but that's a Nixpkgs-wide problem.  It doesn't really make sense to work around it one package at a time.
