From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-notify: init at 0-unstable-2024-03-19
Date: Tue, 02 Apr 2024 02:02:11 +0000
Message-ID: <299557.rc1547049827@nixpkgs.nixlore.dev>
In-Reply-To: <299557.patch.1a1bfe085781@nixpkgs.nixlore.dev>
References: <299557@nixpkgs.nixlore.dev> <299557.patch.1a1bfe085781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299557#discussion_r1547049827
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-notify/package.nix b/pkgs/by-name/gh/gh-notify/package.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenv
> +, fzf
> +, python3
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
