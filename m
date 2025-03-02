From: "nilscc" <nilscc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plover: 4.0.0.dev10 -> 4.0.0
Date: Sun, 02 Mar 2025 10:09:45 +0000
Message-ID: <386254.rc1976589307@nixpkgs.nixlore.dev>
In-Reply-To: <386254.patch.0c19a1775e03@nixpkgs.nixlore.dev>
References: <386254@nixpkgs.nixlore.dev> <386254.patch.0c19a1775e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386254#discussion_r1976589307
X-GitHub-Login: nilscc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,32 +1,32 @@
> -{ lib, fetchFromGitHub, python3Packages, wmctrl, qtbase, mkDerivationWith }:
> +{ lib, fetchFromGitHub, python3, wmctrl, qtbase, mkDerivationWith }:
>  
>  {
>    stable = throw "plover.stable was removed because it used Python 2. Use plover.dev instead."; # added 2022-06-05

Is this still the case? 4.0.0 has officially been released and should be considered stable?
