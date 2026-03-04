From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abb-librws: init at 0-unstable-2023-02-22
Date: Wed, 04 Mar 2026 02:21:13 +0000
Message-ID: <417825.rc2881445010@nixpkgs.nixlore.dev>
In-Reply-To: <417825@nixpkgs.nixlore.dev>
References: <417825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417825#discussion_r2881445010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abb_librws/package.nix b/pkgs/by-name/ab/abb_librws/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +  cmake,
> +  poco,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "abb_librws";

```suggestion
  pname = "abb-librws";
```
also rename the directory
