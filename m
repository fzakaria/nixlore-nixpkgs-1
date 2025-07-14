From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Mon, 14 Jul 2025 17:04:15 +0000
Message-ID: <424782.rc2205402790@nixpkgs.nixlore.dev>
In-Reply-To: <424782.rc2203359848@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev> <424782.rc2203359848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#discussion_r2205402790
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -123,18 +123,10 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -      # `disabledTests` swallows the parameters between square brackets
> -      disabled = [
> -        # https://github.com/tytso/e2fsprogs/issues/152
> -        "test_all_handlers[filesystem.extfs]"
> -      ];
> -    in
> -    [
> -      "--no-cov"

No. Addressed.
