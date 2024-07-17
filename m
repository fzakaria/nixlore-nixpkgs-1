From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 2.2.2 -> 2.2.3
Date: Wed, 17 Jul 2024 16:06:41 +0000
Message-ID: <327511.rc1681324333@nixpkgs.nixlore.dev>
In-Reply-To: <327511.rc1681178086@nixpkgs.nixlore.dev>
References: <327511@nixpkgs.nixlore.dev> <327511.rc1681178086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327511#discussion_r1681324333
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -1,53 +1,107 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-l1ILdO+xb0zx/TFM6Am9j5hq1RnIMNf2HU6YvslAj0w=";
> +    sha256 = "sha256-NJ2G6EkexYE4P3GD7PZ+lLEs1dqnoqIB2zfAOD5SQ8M=";
>    };
>  
> -  isLibrary = true;
> +  patches = [
> +    (fetchpatch {

thanks!
