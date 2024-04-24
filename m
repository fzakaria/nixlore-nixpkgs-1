From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Wed, 24 Apr 2024 22:43:53 +0000
Message-ID: <306548.rc1578600910@nixpkgs.nixlore.dev>
In-Reply-To: <306548.rc1578123725@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev> <306548.rc1578123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#discussion_r1578600910
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -58,20 +54,19 @@ stdenv.mkDerivation rec {
>      gtk4
>      libGL
>      libadwaita
> -    libsoup
> +    libsoup_3

without this, the build will fail
