From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Enable new extra test
Date: Thu, 15 May 2025 06:47:55 +0000
Message-ID: <407077.rc2090408309@nixpkgs.nixlore.dev>
In-Reply-To: <407077.rc2090368683@nixpkgs.nixlore.dev>
References: <407077@nixpkgs.nixlore.dev> <407077.rc2090368683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407077#discussion_r2090408309
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -133,7 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = false;

Linux works fine though. One of the unrelated tests was flaky so had to rerun it, but otherwise fine. :-)
