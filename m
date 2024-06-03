From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sturmflut: init at 0-unstable-2023-04-25
Date: Mon, 03 Jun 2024 10:51:12 +0000
Message-ID: <316460.rc1624216839@nixpkgs.nixlore.dev>
In-Reply-To: <316460.patch.d490a7e69ff3@nixpkgs.nixlore.dev>
References: <316460@nixpkgs.nixlore.dev> <316460.patch.d490a7e69ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316460#discussion_r1624216839
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/sturmflut/package.nix b/pkgs/by-name/st/sturmflut/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pkg-config
> +, imagemagick
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "sturmflut";
> +  version = "git";

According to the [nixpkgs' package naming conventions](https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming) the version should be as follows:

```suggestion
  version = "0-unstable-2023-04-25";
```
