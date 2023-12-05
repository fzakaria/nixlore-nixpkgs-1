From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notejot: fix build with newer vala
Date: Tue, 05 Dec 2023 22:33:59 +0000
Message-ID: <272321.rc1416355936@nixpkgs.nixlore.dev>
In-Reply-To: <272321.patch.fe2ff1d4a8b7@nixpkgs.nixlore.dev>
References: <272321@nixpkgs.nixlore.dev> <272321.patch.fe2ff1d4a8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272321#discussion_r1416355936
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
> @@ -41,6 +42,13 @@ stdenv.mkDerivation rec {
>      libgee
>    ];
>  
> +  patches = [
> +    (fetchpatch {

Explain why the patch is needed - and if it can be removed in the next release.
