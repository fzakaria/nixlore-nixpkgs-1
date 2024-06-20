From: "lpchaim" <lpchaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartcat: init at 1.3.0
Date: Thu, 20 Jun 2024 22:37:58 +0000
Message-ID: <320821.rc1648208172@nixpkgs.nixlore.dev>
In-Reply-To: <320821.rc1647466981@nixpkgs.nixlore.dev>
References: <320821@nixpkgs.nixlore.dev> <320821.rc1647466981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320821#discussion_r1648208172
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    libX11
> +  ];

That's my bad, I didn't realize darwin support required manual intervention. I can't verify the binary itself works myself as I lack a machine to test with, but cross compiling worked at least.
