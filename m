From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grub2
Date: Fri, 04 Oct 2024 08:46:04 +0000
Message-ID: <346264.c2393171154@nixpkgs.nixlore.dev>
In-Reply-To: <346264@nixpkgs.nixlore.dev>
References: <346264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346264#issuecomment-2393171154
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the underlying `fetchzip` is not working/broken in some cases, I propose making [fetchFromSavannah](https://github.com/NixOS/nixpkgs/blob/40e0a94bd13b65c32f6d9567254cd4f99859b28b/pkgs/build-support/fetchsavannah/default.nix#L5:C1) more in line with [fetchFromGitHub](https://github.com/NixOS/nixpkgs/blob/f616934b9200a513aa0e5ae677c01019c9bcb30e/pkgs/build-support/fetchgithub/default.nix#L4:C1), moving the inner fetchzip to fetchgit.
