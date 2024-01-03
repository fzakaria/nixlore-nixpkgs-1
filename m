From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Wed, 03 Jan 2024 14:03:45 +0000
Message-ID: <278003.rc1440487718@nixpkgs.nixlore.dev>
In-Reply-To: <278003.rc1440422534@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.rc1440422534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1440487718
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  preConfigure = ''
> +    tar xzf $sqlitesrc
> +    cd sqlite/
> +    ./configure
> +    make sqlite3.c
> +    cp sqlite3.[ch] ../
> +    cd ../
> +  '';

I'm using `buildPythonPackage`. @SuperSandro2000 @KAction I applied the required changes but I still get the same error.
