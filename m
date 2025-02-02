From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shtris: init at 3.0.0
Date: Sun, 02 Feb 2025 11:47:18 +0000
Message-ID: <378057.rc1938471960@nixpkgs.nixlore.dev>
In-Reply-To: <378057.patch.0bbc1bae1b4f@nixpkgs.nixlore.dev>
References: <378057@nixpkgs.nixlore.dev> <378057.patch.0bbc1bae1b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378057#discussion_r1938471960
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shtris/package.nix b/pkgs/by-name/sh/shtris/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm555 shtris $out/bin/shtris

```suggestion
    install -Dm555 shtris -t $out/bin
```
