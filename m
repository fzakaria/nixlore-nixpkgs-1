From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnake: init at 0.1.1-unstable-2020-02-01
Date: Sun, 09 Feb 2025 18:36:28 +0000
Message-ID: <380682.rc1948166443@nixpkgs.nixlore.dev>
In-Reply-To: <380682.patch.44f6a48030bb@nixpkgs.nixlore.dev>
References: <380682@nixpkgs.nixlore.dev> <380682.patch.44f6a48030bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380682#discussion_r1948166443
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnake/package.nix b/pkgs/by-name/ms/msnake/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cmake,
> +  ncurses,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "msnake";
> +  # last release tag was 13 years ago
> +  version = "unstable-2025-02-09";

```suggestion
  version = "0.1.1-unstable-2025-02-09";
```
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
