From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.blis: 0.7.11 -> 1.0.0
Date: Sat, 31 Aug 2024 22:31:35 +0000
Message-ID: <333221.rc1739928647@nixpkgs.nixlore.dev>
In-Reply-To: <333221.rc1737996282@nixpkgs.nixlore.dev>
References: <333221@nixpkgs.nixlore.dev> <333221.rc1737996282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333221#discussion_r1739928647
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -51,17 +59,14 @@ buildPythonPackage rec {
> [...]
> -  passthru = {
> -    # Do not update to BLIS 0.9.x until the following issue is resolved:
> -    # https://github.com/explosion/thinc/issues/771#issuecomment-1255825935
> -    skipBulkUpdate = true;
> -    updateScript = gitUpdater {
> -      rev-prefix = "v";
> -      ignoredVersions = "0\.9\..*";
> -    };

You're right, I'll add it back.
