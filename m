From: "thornoar" <thornoar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pshash: init at 0.1.14.6
Date: Thu, 13 Mar 2025 16:13:18 +0000
Message-ID: <371852.rc1993868644@nixpkgs.nixlore.dev>
In-Reply-To: <371852.rc1992323216@nixpkgs.nixlore.dev>
References: <371852@nixpkgs.nixlore.dev> <371852.rc1992323216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371852#discussion_r1993868644
X-GitHub-Login: thornoar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +haskellPackages.mkDerivation rec {
> +  pname = "pshash";
> +  version = "0.1.14.5";
> +  src = fetchFromGitHub {
> +    owner = "thornoar";
> +    repo = "pshash";
> +    rev = "v${version}";
> +    hash = "sha256-CPvGoB8kavnLWSY131M5t8c12Mnji5wCVUVmcPOLwRo=";

That's weird, should be all good now, thanks for noticing
