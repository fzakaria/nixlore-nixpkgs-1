From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eaphammer: init at 1.14.1
Date: Tue, 24 Sep 2024 20:45:26 +0000
Message-ID: <344298.rc1774073124@nixpkgs.nixlore.dev>
In-Reply-To: <344298.rc1774066056@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev> <344298.rc1774066056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298#discussion_r1774073124
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eaphammer/package.nix b/pkgs/by-name/ea/eaphammer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    scapy
> +    tqdm
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/eaphammer}
> +    rm README.md *.txt LICENSE

Fixed
