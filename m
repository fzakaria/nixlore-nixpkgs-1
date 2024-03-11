From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Mon, 11 Mar 2024 15:37:04 +0000
Message-ID: <294824.rc1519931935@nixpkgs.nixlore.dev>
In-Reply-To: <294824.rc1519872543@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev> <294824.rc1519872543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#discussion_r1519931935
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -24,8 +24,8 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {

What do you think ?
