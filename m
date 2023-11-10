From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 9.7.0 -> 9.9.0
Date: Fri, 10 Nov 2023 14:21:41 +0000
Message-ID: <266494.rc1389465103@nixpkgs.nixlore.dev>
In-Reply-To: <266494.patch.8db5423a5654@nixpkgs.nixlore.dev>
References: <266494@nixpkgs.nixlore.dev> <266494.patch.8db5423a5654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266494#discussion_r1389465103
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -114,13 +114,13 @@ stdenv.mkDerivation rec {
>    # NOTE: You must also bump:
>    # <nixpkgs/pkgs/development/python-modules/libvirt/default.nix>
>    # SysVirt in <nixpkgs/pkgs/top-level/perl-packages.nix>

Is the comment about SysVirt in perl-packages.nix outdated? If so (SysVirt shouldn't be updated), please update/remove the comment in commit 1, then have the version bump as commit 2.
