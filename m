From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libhangul: 0.1.0 -> 0.2.0
Date: Mon, 13 Jul 2026 20:55:06 +0000
Message-ID: <406162.rc3574084116@nixpkgs.nixlore.dev>
In-Reply-To: <406162.patch.24b041cfa87b@nixpkgs.nixlore.dev>
References: <406162@nixpkgs.nixlore.dev> <406162.patch.24b041cfa87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406162#discussion_r3574084116
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhangul/package.nix b/pkgs/by-name/li/libhangul/package.nix
> @@ -1,29 +1,42 @@
> [...]
> +  version = "0.2.0";
>  
> -  src = fetchurl {
> -    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/libhangul/libhangul-${finalAttrs.version}.tar.gz";
> -    sha256 = "0ni9b0v70wkm0116na7ghv03pgxsfpfszhgyj3hld3bxamfal1ar";
> +  src = fetchFromGitHub {
> +    owner = "libhangul";
> +    repo = "libhangul";

this upstream is used by alpine
