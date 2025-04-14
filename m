From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.hardhat: init
Date: Mon, 14 Apr 2025 09:32:44 +0000
Message-ID: <398498.rc2041779030@nixpkgs.nixlore.dev>
In-Reply-To: <398498.patch.6fcfe8dee576@nixpkgs.nixlore.dev>
References: <398498@nixpkgs.nixlore.dev> <398498.patch.6fcfe8dee576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398498#discussion_r2041779030
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -547,8 +551,8 @@ let
>              python
>              nodejs
>            ]
> -          ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
> -          ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool

Looks like nodeToNix is making changes it is not supposed to do.
