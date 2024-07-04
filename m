From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: init at 3.5.13
Date: Thu, 04 Jul 2024 04:43:31 +0000
Message-ID: <320832.rc1665108830@nixpkgs.nixlore.dev>
In-Reply-To: <320832.patch.58a9a97b34fa@nixpkgs.nixlore.dev>
References: <320832@nixpkgs.nixlore.dev> <320832.patch.58a9a97b34fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320832#discussion_r1665108830
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-G9J1nOK1dM8XC+3Mj8uUnNvM5BiUPzOIRT/T5CZzvqo=";
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''

```
runHook preInstall

... your code

runHook postInstall
```
