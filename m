From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: fix settings type handling
Date: Sun, 23 Mar 2025 22:31:11 +0000
Message-ID: <392495.rc2009275380@nixpkgs.nixlore.dev>
In-Reply-To: <392495.patch.010f3eadf9cb@nixpkgs.nixlore.dev>
References: <392495@nixpkgs.nixlore.dev> <392495.patch.010f3eadf9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392495#discussion_r2009275380
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
> @@ -18,6 +18,7 @@ let
>      nameValuePair
>      optionalString
>      types
> +    isBool

```suggestion
    isBool
    boolToString
```
