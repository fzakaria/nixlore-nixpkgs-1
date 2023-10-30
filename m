From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: fix eval
Date: Mon, 30 Oct 2023 20:46:11 +0000
Message-ID: <264224.rc1376781654@nixpkgs.nixlore.dev>
In-Reply-To: <264224.rc1375828047@nixpkgs.nixlore.dev>
References: <264224@nixpkgs.nixlore.dev> <264224.rc1375828047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264224#discussion_r1376781654
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -40,10 +40,14 @@ stdenv.mkDerivation rec {
>    installTargets = [ "install" "install-docs" ];
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64);

This was marked as broken in some ZHF commit 11ee22d797016be02743a9973fe09e0362bcb91b
But it actually works now and is also supported by the upstream project.
