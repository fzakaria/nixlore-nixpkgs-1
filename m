From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodegen: init at 2.42.0
Date: Sun, 22 Dec 2024 14:55:56 +0000
Message-ID: <367199.rc1894959851@nixpkgs.nixlore.dev>
In-Reply-To: <367199.patch.a0d07c62c472@nixpkgs.nixlore.dev>
References: <367199@nixpkgs.nixlore.dev> <367199.patch.a0d07c62c472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367199#discussion_r1894959851
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcodegen/package.nix b/pkgs/by-name/xc/xcodegen/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp "$(swiftpmBinPath)/${pname}" $out/bin/
> +  '';
> +
> +  meta = with lib; {

`with lib` is deprecated #208242
