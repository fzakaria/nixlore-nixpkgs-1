From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scotty: init at 0.4.1
Date: Sun, 13 Apr 2025 00:51:32 +0000
Message-ID: <395363.rc2040836828@nixpkgs.nixlore.dev>
In-Reply-To: <395363.patch.2d40122e73e7@nixpkgs.nixlore.dev>
References: <395363@nixpkgs.nixlore.dev> <395363.patch.2d40122e73e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395363#discussion_r2040836828
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotty/package.nix b/pkgs/by-name/sc/scotty/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      package = finalAttrs.finalPackage;
> +    };
> +
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Transfers your listens between various music listen tracking and streaming services.";

```suggestion
    description = "Transfers your listens between various music listen tracking and streaming services";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
> Not end with a period (or any punctuation for that matter).
