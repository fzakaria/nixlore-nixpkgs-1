From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: init at 0.11.0
Date: Tue, 06 Feb 2024 11:21:59 +0000
Message-ID: <286147.rc1479616664@nixpkgs.nixlore.dev>
In-Reply-To: <286147.rc1479310802@nixpkgs.nixlore.dev>
References: <286147@nixpkgs.nixlore.dev> <286147.rc1479310802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286147#discussion_r1479616664
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    cp -n -r ./bpf/objs $out/lib/tetragon/bpf
> +    mkdir -p $out/lib/tetragon/tetragon.tp.d/
> +    install -m755 -D ./tetra $out/bin/tetra
> +    install -m755 -D ./tetragon $out/bin/tetragon
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Done!
