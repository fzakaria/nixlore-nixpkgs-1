From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Thu, 28 Mar 2024 07:50:11 +0000
Message-ID: <298048.rc1542459335@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1539845448@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1539845448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1542459335
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  configureFlags = [
> +    "TOOLCHAIN_FOR_TARGET=llvm"
> +    "--enable-all"
> +  ];
> +
> +  installFlags = [ "destdir=$out" "manprefix=/share" ];
> +
> +  outputs = [ "out" "doc" "dev" "man" ];

I hope this helps @mintsuki 

![image](https://github.com/NixOS/nixpkgs/assets/5737016/662dfc3b-5d5b-437a-90ff-44b8ef477b17)
