From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix pname misuse, part 1
Date: Sat, 13 Jul 2024 01:39:20 +0000
Message-ID: <326683.rc1676654820@nixpkgs.nixlore.dev>
In-Reply-To: <326683.patch.d1bbebda7695@nixpkgs.nixlore.dev>
References: <326683@nixpkgs.nixlore.dev> <326683.patch.d1bbebda7695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326683#discussion_r1676654820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/orbitron/default.nix b/pkgs/data/fonts/orbitron/default.nix
> @@ -6,7 +6,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    src = fetchFromGitHub {
>      owner = "theleagueof";
> -    repo = finalAttrs.pname;

`finalAttrs` no longer used here.
