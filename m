From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 21:32:56 +0000
Message-ID: <381975.rc1956743223@nixpkgs.nixlore.dev>
In-Reply-To: <381975.rc1956717340@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.rc1956717340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1956743223
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -1,51 +1,63 @@
> [...]
> +      xxhash
> +    ];
>  
>    pyproject = false;
>    configureScript = "./configure.sh";
>  
> +  configureFlags = [
> +    "--use-system-pyzstd"

Yeah, just seemed weird to ask it to use a system dependency if you didn't provide one.
