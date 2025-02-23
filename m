From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Sun, 23 Feb 2025 02:05:52 +0000
Message-ID: <384150.rc1966649849@nixpkgs.nixlore.dev>
In-Reply-To: <384150.rc1966447514@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev> <384150.rc1966447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#discussion_r1966649849
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -95,6 +98,7 @@ stdenv.mkDerivation rec {
>    makeFlags = optionals (debug) [ "CFLAGS+=-Og" "CFLAGS+=-ggdb" ];

I Googled and grepped around here and came up empty-handed: not sure how to pass these flags through to a CMAKE-generated ninja build as flags. I have moved these to a preconfigure sh export.
