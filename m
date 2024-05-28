From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hellmaker: init 0-unstable-2023-03-18
Date: Tue, 28 May 2024 11:31:46 +0000
Message-ID: <314583.rc1617071959@nixpkgs.nixlore.dev>
In-Reply-To: <314583.rc1614694499@nixpkgs.nixlore.dev>
References: <314583@nixpkgs.nixlore.dev> <314583.rc1614694499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314583#discussion_r1617071959
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hellmaker/package.nix b/pkgs/by-name/he/hellmaker/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchFromGitHub
> +, python3
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hell-maker";
> +  version = "unstable-2023-03-18";

```suggestion
  version = "0-unstable-2023-03-18";
```
per the section of `pkgs/README.md` that you linked:
> If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be `0`.
> Example: Given a project that has no tags / released versions at all, or applies versionless tags like latest or `YYYY-MM-DD-Build`, a commit authored on March 15, 2022 would have `version = "0-unstable-2022-03-15"`.
