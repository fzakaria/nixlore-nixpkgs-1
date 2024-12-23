From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supergee: init at 0-unstable-2023-11-21
Date: Mon, 23 Dec 2024 02:50:00 +0000
Message-ID: <367050.rc1895181868@nixpkgs.nixlore.dev>
In-Reply-To: <367050.patch.a8fe4730e372@nixpkgs.nixlore.dev>
References: <367050@nixpkgs.nixlore.dev> <367050.patch.a8fe4730e372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367050#discussion_r1895181868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supergee/package.nix b/pkgs/by-name/su/supergee/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  sourceRoot = "${finalAttrs.src.name}/src";
> +
> +  dontUseCmakeConfigure = true;
> +
> +  meta = {
> +    homepage = "https://github.com/DannyGB/SuperGee";
> +    mainProgram = "SuperG";
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.linux;
```
