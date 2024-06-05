From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-plugins: init at 1.0.2
Date: Wed, 05 Jun 2024 14:10:04 +0000
Message-ID: <317155.rc1627866691@nixpkgs.nixlore.dev>
In-Reply-To: <317155.rc1625816132@nixpkgs.nixlore.dev>
References: <317155@nixpkgs.nixlore.dev> <317155.rc1625816132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317155#discussion_r1627866691
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/plugins.nix b/pkgs/applications/audio/csound/plugins.nix
> @@ -0,0 +1,78 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, gettext, runCommand
> +, csound
> +, libjack2 ? null

I have added `enableX` flags for each plugin.
