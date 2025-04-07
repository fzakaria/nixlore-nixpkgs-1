From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 08:37:27 +0000
Message-ID: <396506.rc2030738396@nixpkgs.nixlore.dev>
In-Reply-To: <396506.rc2030466559@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev> <396506.rc2030466559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#discussion_r2030738396
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic.nix b/nixos/tests/cosmic.nix
> @@ -0,0 +1,127 @@
> +{
> +  lib,
> +  pkgs,

I would suggest specifically setting meta.platforms to Linux.
