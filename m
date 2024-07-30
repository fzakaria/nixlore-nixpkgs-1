From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 30 Jul 2024 07:43:22 +0000
Message-ID: <330897.rc1696481794@nixpkgs.nixlore.dev>
In-Reply-To: <330897.rc1696451765@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.rc1696451765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1696481794
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -8,32 +8,22 @@
> [...]
> -      -    conf.check_cfg(package='libpcap', uselib_store='PCAP',
> -      +    conf.check_cfg(package="", uselib_store='PCAP',
> -    EOF
> -  '';
> -
>    nativeBuildInputs = [ pkg-config sphinx wafHook ];
> -  buildInputs = [ libpcap ndn-cxx openssl ];
> +  buildInputs = [ dpkg libpcap ndn-cxx openssl ];

They fixed the package configuration in upstream, the same way we would change it with the patch.
