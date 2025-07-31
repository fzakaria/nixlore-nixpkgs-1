From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2 2.2.0 update
Date: Thu, 31 Jul 2025 11:57:52 +0000
Message-ID: <318618.rc2245177332@nixpkgs.nixlore.dev>
In-Reply-To: <318618.patch.1b8293b45bf9@nixpkgs.nixlore.dev>
References: <318618@nixpkgs.nixlore.dev> <318618.patch.1b8293b45bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318618#discussion_r2245177332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
> @@ -2,15 +2,15 @@
> [...]
>      url = "mirror://sourceforge/iperf2/files/${pname}-${version}.tar.gz";
> -    sha256 = "1yflnj2ni988nm0p158q8lnkiq2gn2chmvsglyn2gqmqhwp3jaq6";
> +    sha256 = "16810a9575e4c6dd65e4a18ab5df3cdac6730b3c832cf080a8990f132f68364a";
>    };
>  
>    hardeningDisable = [ "format" ];
> -  configureFlags = [ "--enable-fastsampling" ];
> +  #configureFlags = [ "--enable-fastsampling" ];

What's the reason behind this?
