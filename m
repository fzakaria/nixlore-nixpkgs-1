From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 2.2.1
Date: Sat, 07 Sep 2024 14:25:27 +0000
Message-ID: <340257.rc1748129333@nixpkgs.nixlore.dev>
In-Reply-To: <340257.r2287529326@nixpkgs.nixlore.dev>
References: <340257@nixpkgs.nixlore.dev> <340257.r2287529326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340257#discussion_r1748129333
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qt-scrcpy/package.nix b/pkgs/by-name/qt/qt-scrcpy/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -r ../output/x64/Release/* $out/bin
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
