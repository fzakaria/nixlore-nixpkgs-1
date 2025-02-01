From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iperf2: 2.1.4 -> 2.2.1
Date: Sat, 01 Feb 2025 05:00:57 +0000
Message-ID: <378166.rc1938197870@nixpkgs.nixlore.dev>
In-Reply-To: <378166.patch.34ae57af26df@nixpkgs.nixlore.dev>
References: <378166@nixpkgs.nixlore.dev> <378166.patch.34ae57af26df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378166#discussion_r1938197870
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
> @@ -6,11 +6,11 @@
>  
>  stdenv.mkDerivation rec {

would be nice to get rid of `rec` using the `finalAttrs` pattern . I also think the use of pname in src.url is discouraged in nixpkgs (for instance I sometimes change pname when overriding a software, which could break here).
