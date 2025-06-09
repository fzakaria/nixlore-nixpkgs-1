From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palera1n: init at 2.0.2
Date: Mon, 09 Jun 2025 06:25:24 +0000
Message-ID: <394580.rc2135109501@nixpkgs.nixlore.dev>
In-Reply-To: <394580.patch.b74b9b136335@nixpkgs.nixlore.dev>
References: <394580@nixpkgs.nixlore.dev> <394580.patch.b74b9b136335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394580#discussion_r2135109501
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +  prePatch = ''
> +    mkdir -p src/resources
> +
> +    cp ${checkra1n-macos} src/resources/checkra1n-macos
> +    cp ${checkra1n-linux-arm64} src/resources/checkra1n-linux-arm64
> +    cp ${checkra1n-linux-armel} src/resources/checkra1n-linux-armel
> +    cp ${checkra1n-linux-x86} src/resources/checkra1n-linux-x86
> +    cp ${checkra1n-linux-x86_64} src/resources/checkra1n-linux-x86_64

Can we only supply needed platforms here?
