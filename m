From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Wed, 15 May 2024 12:58:01 +0000
Message-ID: <311935.rc1601598710@nixpkgs.nixlore.dev>
In-Reply-To: <311935.r2057937475@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev> <311935.r2057937475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1601598710
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wideriver/default.nix b/pkgs/applications/window-managers/wideriver/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    export DESTDIR=$out
> +    export PREFIX=""
> +
> +    make install
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/292468
