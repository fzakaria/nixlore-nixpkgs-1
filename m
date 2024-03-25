From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Mon, 25 Mar 2024 11:36:56 +0000
Message-ID: <298048.rc1537449642@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1535714758@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1535714758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1537449642
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ./configure --enable-all
> +  '';
> +  buildPhase = ''
> +    make -j $(nproc)
> +  '';
> +  installPhase = ''
> +    cp -R bin/. $out
> +  '';

> outputs = [ "out" "doc" "dev" "man" ];

love it, thanks!
