From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsdiag: init at 2.5.0
Date: Thu, 17 Oct 2024 23:11:07 +0000
Message-ID: <348593.rc1805569881@nixpkgs.nixlore.dev>
In-Reply-To: <348593.rc1801008680@nixpkgs.nixlore.dev>
References: <348593@nixpkgs.nixlore.dev> <348593.rc1801008680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348593#discussion_r1805569881
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attack-flow/package.nix b/pkgs/by-name/at/attack-flow/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "attack-flow";
> +  version = "2.1.7";

`attack-flow` should have been part of this PR. Sorry for that.
