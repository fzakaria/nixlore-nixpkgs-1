From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjodycode: fix on darwin by adding fixDarwinDylibNames
Date: Thu, 29 Aug 2024 09:33:31 +0000
Message-ID: <336534.rc1735888108@nixpkgs.nixlore.dev>
In-Reply-To: <336534.rc1735502042@nixpkgs.nixlore.dev>
References: <336534@nixpkgs.nixlore.dev> <336534.rc1735502042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336534#discussion_r1735888108
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjodycode/default.nix b/pkgs/development/libraries/libjodycode/default.nix
> @@ -32,8 +35,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {

Will do both.
