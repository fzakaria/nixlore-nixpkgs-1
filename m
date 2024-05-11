From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sat, 11 May 2024 11:02:25 +0000
Message-ID: <310810.rc1597426210@nixpkgs.nixlore.dev>
In-Reply-To: <310810.r2051181249@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev> <310810.r2051181249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597426210
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix b/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      tree
> +      mkdir -p $out/lib
> +      cp -R libffmpeg.so $out/lib/
> +
> +      runHook postInstall
> +    '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

trcaking issue: #292468
