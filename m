From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unstoppableswap: init at 0.6.3
Date: Sat, 03 Aug 2024 16:59:25 +0000
Message-ID: <296637.rc1702847625@nixpkgs.nixlore.dev>
In-Reply-To: <296637.patch.dcbb1a00b352@nixpkgs.nixlore.dev>
References: <296637@nixpkgs.nixlore.dev> <296637.patch.dcbb1a00b352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296637#discussion_r1702847625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unstoppableswap/package.nix b/pkgs/by-name/un/unstoppableswap/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +
> +  postInstall = ''
> +    makeWrapper ${lib.getExe electron} $out/bin/UnstoppableSwap \
> +        --add-flags $out/lib/node_modules/unstoppableswap-gui/dist/main/main.js

```suggestion
      --add-flags $out/lib/node_modules/unstoppableswap-gui/dist/main/main.js
```
