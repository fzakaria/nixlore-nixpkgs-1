From: "Orbsa" <Orbsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noita-entangled-worlds: init at 0.32.5
Date: Thu, 19 Dec 2024 00:29:04 +0000
Message-ID: <365769.rc1890987053@nixpkgs.nixlore.dev>
In-Reply-To: <365769.rc1889547834@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev> <365769.rc1889547834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769#discussion_r1890987053
X-GitHub-Login: Orbsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/IntQuant/noita_entangled_worlds/releases/download/v${version}/noita-proxy-linux.zip";
> +    sha256 = "sha256-Qx25tvmq/0NDvDnnqw+8HoQP5uzoMXKsK2PsiVntW+4=";
> +  };
> +
> +  # Include unzip and makeWrapper in the build environment
> +  nativeBuildInputs = [
> +    pkgs.unzip

see above comment
