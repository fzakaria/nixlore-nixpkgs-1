From: "1nv0k32" <1nv0k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpaca-proxy: init at 2.0.9
Date: Sun, 04 Aug 2024 18:15:16 +0000
Message-ID: <332058.rc1703333007@nixpkgs.nixlore.dev>
In-Reply-To: <332058.rc1703321928@nixpkgs.nixlore.dev>
References: <332058@nixpkgs.nixlore.dev> <332058.rc1703321928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332058#discussion_r1703333007
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alpaca-proxy/package.nix b/pkgs/by-name/al/alpaca-proxy/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.BuildVersion=v${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/alpaca $out/bin/alpaca-proxy

That was a good point. Applied :D
