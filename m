From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Thu, 07 Nov 2024 15:59:49 +0000
Message-ID: <320396.rc1832935095@nixpkgs.nixlore.dev>
In-Reply-To: <320396.patch.73307b55a1e5@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.patch.73307b55a1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1832935095
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = {
> +    description = "A decentralized, privacy-preserving, multi-party messaging app";
> +    homepage = "https://cwtch.im/";
> +    changelog = "https://cwtch.im/changelog/";
> +    license = lib.licenses.mit;
> +    mainProgram = "cwtch";
> +    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;

```suggestion
    platforms = [ "x86_64-linux" ];
```
Flutter doesn't support 32 bit Linux
