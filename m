From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Sun, 14 Apr 2024 13:00:49 +0000
Message-ID: <288895.rc1564715906@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1564652350@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1564652350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1564715906
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "1.8";
> +
> +  src = fetchurl {
> +    url = "http://project-rainbowcrack.com/rainbowcrack-${version}-linux64.zip";
> +    hash = "sha256-xMC9teHiDvBY/VHV63TsNQjdcuLqHGeXUyjHvRTO9HQ=";
> +  };
> +
> +  buildInputs = [ alglib unzip ];

changes made stdenNoCC to stdenv, autoPatchelfHook and runtimedependencies added, this way is most preferred Thank you @Aleksanaa
