From: "sertel" <sertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] coqPackages.mathcomp-analysis: 0.6.6 -> 1.0.0
Date: Wed, 31 Jan 2024 13:55:30 +0000
Message-ID: <285276.rc1472858243@nixpkgs.nixlore.dev>
In-Reply-To: <285276.rc1472854642@nixpkgs.nixlore.dev>
References: <285276@nixpkgs.nixlore.dev> <285276.rc1472854642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285276#discussion_r1472858243
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -26,16 +29,19 @@ let
> [...]
> -      { cases = [ (isGe "8.14") (range "1.13" "1.15") ];         out = "0.5.2"; }
> -      { cases = [ (range "8.13" "8.15") (range "1.13" "1.14") ]; out = "0.5.1"; }
> -      { cases = [ (range "8.13" "8.15") (range "1.12" "1.14") ]; out = "0.3.13"; }
> -      { cases = [ (range "8.11" "8.14") (range "1.12" "1.13") ]; out = "0.3.10"; }
> -      { cases = [ (range "8.10" "8.12") "1.11.0" ];              out = "0.3.3"; }
> -      { cases = [ (range "8.10" "8.11") "1.11.0" ];              out = "0.3.1"; }
> -      { cases = [ (range "8.8"  "8.11") (range "1.8" "1.10") ];  out = "0.2.3"; }
> +      { cases = [ (range "8.15" "8.19") (range "2.0.0" "2.2.0")   ]; out = "1.0.0" ; }

Ah yes, that was a copy-paste error. Sorry about that.
