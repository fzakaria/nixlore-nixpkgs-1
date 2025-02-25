From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Tue, 25 Feb 2025 00:31:30 +0000
Message-ID: <384150.rc1968621909@nixpkgs.nixlore.dev>
In-Reply-To: <384150.rc1966447421@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev> <384150.rc1966447421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#discussion_r1968621909
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -173,6 +178,10 @@ stdenv.mkDerivation rec {
>      unixODBC
>      libdeflate
>      opencascade-occt
> +    protobuf

Awesome, no worries - always good to double-check.
