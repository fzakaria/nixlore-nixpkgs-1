From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.18.1 -> 0.21.0
Date: Sat, 18 Jan 2025 11:44:16 +0000
Message-ID: <374710.rc1921050051@nixpkgs.nixlore.dev>
In-Reply-To: <374710.patch.9e9d455f042f@nixpkgs.nixlore.dev>
References: <374710@nixpkgs.nixlore.dev> <374710.patch.9e9d455f042f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374710#discussion_r1921050051
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
> @@ -17,11 +17,13 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://archive.apache.org/dist/thrift/${version}/${pname}-${version}.tar.gz";
> -    hash = "sha256-BMbxDl14jKeOE+4u8NIVLHsHDAr1VIPWuULinP8pZyY=";
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "thrift";
> +    rev = "v0.21.0";

Use the new "tag =" instead of "rev =" here?
