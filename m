From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Wed, 13 Aug 2025 08:16:27 +0000
Message-ID: <347353.rc2272467545@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.5ae9c6959e54@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.5ae9c6959e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2272467545
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    yarnConfigHook
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  NODE_ENV = "production";

```suggestion
  env.NODE_ENV = "production";
```
