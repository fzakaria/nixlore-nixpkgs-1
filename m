From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graplang: init at 1.46
Date: Fri, 08 Dec 2023 12:34:53 +0000
Message-ID: <272864.rc1420377702@nixpkgs.nixlore.dev>
In-Reply-To: <272864.rc1420367574@nixpkgs.nixlore.dev>
References: <272864@nixpkgs.nixlore.dev> <272864.rc1420367574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272864#discussion_r1420377702
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graplang/package.nix b/pkgs/by-name/gr/graplang/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +, flex, bison }:
> +
> +stdenv.mkDerivation {
> +  pname = "graplang";
> +  version = "1.46";
> +
> +  src = fetchurl {
> +    url = "https://www.lunabase.org/~faber/Vault/software/grap/grap-1.46.tar.gz";

👍 🤦
