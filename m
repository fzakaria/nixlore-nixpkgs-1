From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Mon, 24 Feb 2025 11:52:24 +0000
Message-ID: <384740.rc1967497062@nixpkgs.nixlore.dev>
In-Reply-To: <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1967497062
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "roomarranger";
> +  version = "10.0.1";
> +
> +  src = fetchurl {
> +    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1001-linux64.tar.gz";
> +    sha256 = "OwJSOfyTQinVKzrJftpFa5NN1kGweBezedpL2aE4LbE=";

changed to `hash = "sha256-OwJSOfyTQinVKzrJftpFa5NN1kGweBezedpL2aE4LbE=";`
