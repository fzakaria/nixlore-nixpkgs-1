From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Fri, 18 Oct 2024 19:33:25 +0000
Message-ID: <348821.rc1806941546@nixpkgs.nixlore.dev>
In-Reply-To: <348821.patch.a97965860486@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev> <348821.patch.a97965860486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#discussion_r1806941546
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    unzip
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    unzip $src

No longer necessary, the zip file is automatically extracted
```suggestion
```
