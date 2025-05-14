From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Wed, 14 May 2025 20:45:57 +0000
Message-ID: <400046.rc2089725725@nixpkgs.nixlore.dev>
In-Reply-To: <400046.patch.840f68ebe868@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev> <400046.patch.840f68ebe868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#discussion_r2089725725
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  qttools,
> +  zlib,
> +  gnumake,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "x2gokdriveclient";
> +  version = "0.0.0.1";

I'm not sure whether 0.0.0.1 really is the version we should package as it's quite old and there were quite a few commits after that. But I'll leave that decision up to you.
