From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stratisd: 3.7.3 -> 3.8.0
Date: Thu, 13 Mar 2025 04:39:31 +0000
Message-ID: <389415.rc1992777921@nixpkgs.nixlore.dev>
In-Reply-To: <389415.patch.227cc6ec7328@nixpkgs.nixlore.dev>
References: <389415@nixpkgs.nixlore.dev> <389415.patch.227cc6ec7328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389415#discussion_r1992777921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stratis-cli/package.nix b/pkgs/by-name/st/stratis-cli/package.nix
> @@ -7,14 +7,14 @@
> [...]
>      owner = "stratis-storage";
>      repo = pname;
>      tag = "v${version}";
> -    hash = "sha256-F/RP/bWf2fV1IvNbrkYX3d94om1kACNe+oJI8pXM5P4=";
> +    hash = "sha256-hbkklUX8QHGl9O+0Bcem6nbwyp6jbzFz5YtArh0W0oE=";
>    };
>  
>    nativeBuildInputs = with python3Packages; [

```suggestion
  build-system = with python3Packages; [
```
and `dependencies`
