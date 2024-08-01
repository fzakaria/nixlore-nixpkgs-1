From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: 3.3.8, calamares-nixos-extensions: 0.3.18
Date: Thu, 01 Aug 2024 21:58:10 +0000
Message-ID: <331607.rc1700918468@nixpkgs.nixlore.dev>
In-Reply-To: <331607.rc1700860995@nixpkgs.nixlore.dev>
References: <331607@nixpkgs.nixlore.dev> <331607.rc1700860995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331607#discussion_r1700918468
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -5,10 +5,10 @@ stdenv.mkDerivation rec {
>    version = "0.3.16";

@emilazy Right, and if we were going to merge this without a new tag on calamares-nixos-extensions, I'd agree. But my plan is to create a new tag on that repo and update this PR to point to it before removing the "draft" status from this PR.
