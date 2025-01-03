From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsquic: init at 2.4.7
Date: Fri, 03 Jan 2025 16:28:40 +0000
Message-ID: <370390.rc1901957385@nixpkgs.nixlore.dev>
In-Reply-To: <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
References: <370390@nixpkgs.nixlore.dev> <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370390#discussion_r1901957385
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    sha256 = "WveyZ9rMevLTc5C4cgMFcnj0O6Hd+HcfU8ccD6VBgyU=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    perl
> +    coreutils

I think this is redundant because of coreutils being provided in the stdenv. Remove it, give it a try, if it doesn't fail then you can push the change.
