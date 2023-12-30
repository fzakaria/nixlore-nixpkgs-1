From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: 0.1.0 -> 0.3.8
Date: Sat, 30 Dec 2023 06:11:51 +0000
Message-ID: <277606.rc1438478149@nixpkgs.nixlore.dev>
In-Reply-To: <277606.patch.c387a33b18f9@nixpkgs.nixlore.dev>
References: <277606@nixpkgs.nixlore.dev> <277606.patch.c387a33b18f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277606#discussion_r1438478149
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
> @@ -1,32 +1,34 @@
> [...]
> -  nativeBuildInputs = [ makeBinaryWrapper ];
> -
> -  installPhase = ''
> -    runHook preInstall
> +  version = "0.3.8";
> 
> -    install -D -m 755 ./extism_cli/__init__.py "$out/bin/extism"
> +  nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];
```
