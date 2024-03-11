From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Mon, 11 Mar 2024 15:00:55 +0000
Message-ID: <294824.rc1519872543@nixpkgs.nixlore.dev>
In-Reply-To: <294824.patch.5b882503cf54@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev> <294824.patch.5b882503cf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#discussion_r1519872543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -24,8 +24,8 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {

If we want to keep this, we should append ``-unstable-XX-XX-XXXX`` to the version variable and fill in the Xs with the date of hte commit in iso format.
