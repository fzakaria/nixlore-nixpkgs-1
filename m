From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Tue, 03 Jun 2025 11:00:55 +0000
Message-ID: <409007.rc2123462693@nixpkgs.nixlore.dev>
In-Reply-To: <409007.patch.74799e9308d5@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev> <409007.patch.74799e9308d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2123462693
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -11,21 +11,22 @@
>  }:
>  python3Packages.buildPythonApplication rec {
>    pname = "harlequin";
> -  version = "2.0.0";
> +  version = "2.1.2";

Naturally the version bump should appear in a commit after the `*-sql: init at *` commit.
