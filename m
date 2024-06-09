From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxcs: init at 1.1.0
Date: Sun, 09 Jun 2024 07:24:12 +0000
Message-ID: <318453.rc1632195821@nixpkgs.nixlore.dev>
In-Reply-To: <318453.patch.305f2d8dd46f@nixpkgs.nixlore.dev>
References: <318453@nixpkgs.nixlore.dev> <318453.patch.305f2d8dd46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318453#discussion_r1632195821
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sxcs/package.nix b/pkgs/by-name/sx/sxcs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  outputs = [ "out" "man" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm 755 sxcs $out/bin/sxcs

```suggestion
    install -Dm755 sxcs -t $out/bin
```
