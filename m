From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: 0.4.0 -> 0.5.1
Date: Tue, 17 Sep 2024 19:26:26 +0000
Message-ID: <342392.rc1763788867@nixpkgs.nixlore.dev>
In-Reply-To: <342392.rc1763321712@nixpkgs.nixlore.dev>
References: <342392@nixpkgs.nixlore.dev> <342392.rc1763321712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342392#discussion_r1763788867
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -8,16 +8,16 @@
>  
>  rustPlatform.buildRustPackage rec {

I learned something new today :-) I'm okay with either one, or neither since the version of fuzzel will always be correct if taking both directly from the same channel branches.
