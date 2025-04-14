From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Mon, 14 Apr 2025 07:41:34 +0000
Message-ID: <397213.rc2041585335@nixpkgs.nixlore.dev>
In-Reply-To: <397213.rc2041114291@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev> <397213.rc2041114291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#discussion_r2041585335
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macpm/package.nix b/pkgs/by-name/ma/macpm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "macpm";
> +  version = "2024-11-19";
> +  format = "setuptools";
> +
> +  disabled = python3Packages.pythonOlder "3.7";
> +

ok, respinning with changes
