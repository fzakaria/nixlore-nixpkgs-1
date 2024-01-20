From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svndumpsanitizer: init at 2.0.7
Date: Sat, 20 Jan 2024 21:20:15 +0000
Message-ID: <282398.rc1460670106@nixpkgs.nixlore.dev>
In-Reply-To: <282398.rc1460647626@nixpkgs.nixlore.dev>
References: <282398@nixpkgs.nixlore.dev> <282398.rc1460647626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282398#discussion_r1460670106
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svndumpsanitizer/package.nix b/pkgs/by-name/sv/svndumpsanitizer/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp svndumpsanitizer $out/bin
> +  '';
> +  meta = with lib; {
> +    description = "Alternative to svndumpfilter that discovers which nodes should actually be kept";
> +    homepage = "https://miria.homelinuxserver.org/svndumpsanitizer";
> +    license = licenses.gpl3;

Good catch! I don't know how I missed this…
