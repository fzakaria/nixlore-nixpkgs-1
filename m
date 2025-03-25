From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mum: init at 0.5.1
Date: Tue, 25 Mar 2025 21:45:13 +0000
Message-ID: <391666.rc2012983952@nixpkgs.nixlore.dev>
In-Reply-To: <391666.rc2008990094@nixpkgs.nixlore.dev>
References: <391666@nixpkgs.nixlore.dev> <391666.rc2008990094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391666#discussion_r2012983952
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mum/package.nix b/pkgs/by-name/mu/mum/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    openssl
> +  ];
> +
> +  postInstall = ''
> +    install -Dm 755 documentation/mumctl.1 $out/share/man/man1/mumctl.1
> +    install -Dm 755 documentation/mumd.1 $out/share/man/man1/mumd.1
> +    install -Dm 755 documentation/mumdrc.5 $out/share/man/man5/mumdrc.5
> +  '';

No, there is a binary for installing man pages I believe.
