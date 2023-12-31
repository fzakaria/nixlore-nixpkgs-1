From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Sun, 31 Dec 2023 18:50:20 +0000
Message-ID: <267064.rc1438918562@nixpkgs.nixlore.dev>
In-Reply-To: <267064.r1799684222@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.r1799684222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1438918562
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitbox/default.nix b/pkgs/applications/blockchains/bitbox/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    cp frontends/qt/build/BitBox $out/bin/bitbox
> +    cp frontends/qt/build/assets.rcc $out/bin
> +    cp frontends/qt/server/libserver.so $out/lib
> +    install -Dt $out/lib/udev/rules.d ${./rules.d}/*
> +  '';
> +
> +  buildInputs = [ qtwebengine ];
> +  nativeBuildInputs = [

```suggestion
  buildInputs = [ qtwebengine ];

  nativeBuildInputs = [
```
small formatting thing.
