From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbsdgames: init at 5-unstable-2023-03-13
Date: Tue, 10 Sep 2024 14:51:57 +0000
Message-ID: <340530.rc1752142084@nixpkgs.nixlore.dev>
In-Reply-To: <340530.patch.deff7c8eef49@nixpkgs.nixlore.dev>
References: <340530@nixpkgs.nixlore.dev> <340530.patch.deff7c8eef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340530#discussion_r1752142084
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbsdgames/package.nix b/pkgs/by-name/nb/nbsdgames/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installShellFiles,
> +  pkg-config,
> +  ncurses,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nbsdgames";
> +  version = "unstable-2023-03-13";

From https://repology.org/project/nbsdgames/versions it seems that the current packaged version is `5`.
Per our version policies, it should be:

```suggestion
  version = "5-unstable-2023-03-13";
```
