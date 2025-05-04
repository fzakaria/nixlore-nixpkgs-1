From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Sun, 04 May 2025 11:52:54 +0000
Message-ID: <404038.rc2072596715@nixpkgs.nixlore.dev>
In-Reply-To: <404038.patch.24234fde08a2@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.patch.24234fde08a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2072596715
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "finalmouse-udev-rules";
> +  version = "unstable-2025-05-04";

We use the date of the revision for the unstable verions. Don't forget to also prefix the major version (here `0`, since there is no prior one)
```suggestion
  version = "0-unstable-2023-11-18";
``
