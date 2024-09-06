From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Fri, 06 Sep 2024 09:27:33 +0000
Message-ID: <339533.rc1746809139@nixpkgs.nixlore.dev>
In-Reply-To: <339533.rc1746361806@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev> <339533.rc1746361806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1746809139
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cato/default.nix b/pkgs/applications/networking/cato/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cd source
> +    runHook postUnpack
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    mv etc $out/etc

Having said that, the contents of cato-client.conf is just the following line:
```
/usr/lib/cato
```
I think it can be safely binned :joy:
