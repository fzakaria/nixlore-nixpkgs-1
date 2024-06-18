From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-plugins: init at 1.0.2
Date: Tue, 18 Jun 2024 04:39:29 +0000
Message-ID: <317155.rc1643767478@nixpkgs.nixlore.dev>
In-Reply-To: <317155.rc1625816132@nixpkgs.nixlore.dev>
References: <317155@nixpkgs.nixlore.dev> <317155.rc1625816132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317155#discussion_r1643767478
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/plugins.nix b/pkgs/applications/audio/csound/plugins.nix
> @@ -0,0 +1,78 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, gettext, runCommand
> +, csound
> +, libjack2 ? null

This is hard to explain. A concrete example is better:

https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567661913
