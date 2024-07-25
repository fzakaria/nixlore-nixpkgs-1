From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 25 Jul 2024 01:39:33 +0000
Message-ID: <320189.rc1690676302@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1682367758@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1682367758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1690676302
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildPythonPackage,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "verilogae";
> +  version = "1.0.0";
> +
> +  src = fetchurl {

@SuperSandro2000 I don't mean to be rude but all of this has previously been mentioned. It has become overwhelming especially since there are now multiple reviewers with no clear progress of getting this finalized. I think a PR shouldn't need more than 3 reviewers at one time.
