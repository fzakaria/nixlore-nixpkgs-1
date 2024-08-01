From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: 3.3.8, calamares-nixos-extensions: 0.3.18
Date: Thu, 01 Aug 2024 21:09:17 +0000
Message-ID: <331607.rc1700868448@nixpkgs.nixlore.dev>
In-Reply-To: <331607.rc1700860995@nixpkgs.nixlore.dev>
References: <331607@nixpkgs.nixlore.dev> <331607.rc1700860995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331607#discussion_r1700868448
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -5,10 +5,10 @@ stdenv.mkDerivation rec {
>    version = "0.3.16";

I don't think we'll merge this until the nixos-extensions repo has been merged. Sure, tagging is maybe not the most relevant on it, but I'll keep with the tradition for now, and update the version here when we have a new tag.
