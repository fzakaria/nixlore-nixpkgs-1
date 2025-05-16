From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 21:53:50 +0000
Message-ID: <407718.rc2093714771@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093697941@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093697941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093714771
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  numpy,
> +  protobuf,
> +  pyparsing,
> +}:
> +
> +buildPythonPackage {
> +  pname = "typedunits";
> +  version = "unstable-2025-05-09";

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format

There are no upstream versions yet. Would it make more sense to just build this as a subpackage of `python3Packages.cirq-google`?
