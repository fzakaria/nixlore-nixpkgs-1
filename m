From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isisdl: init at 1.3.20
Date: Sat, 27 Jul 2024 11:03:01 +0000
Message-ID: <312629.rc1693940382@nixpkgs.nixlore.dev>
In-Reply-To: <312629.patch.62ec584ddfc7@nixpkgs.nixlore.dev>
References: <312629@nixpkgs.nixlore.dev> <312629.patch.62ec584ddfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312629#discussion_r1693940382
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ] ++ lib.optionals withFFmpeg [
> +    ffmpeg
> +  ];
> +
> +  # disable tests since they require valid login credentials
> +  doCheck = false;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
