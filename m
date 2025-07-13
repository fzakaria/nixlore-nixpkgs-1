From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: add nginx options
Date: Sun, 13 Jul 2025 21:53:50 +0000
Message-ID: <421466.rc2203534731@nixpkgs.nixlore.dev>
In-Reply-To: <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
References: <421466@nixpkgs.nixlore.dev> <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421466#discussion_r2203534731
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -131,6 +137,24 @@ in
>          '';
>        };
>  
> +      nginx = {
> +        createLocally = lib.mkOption {

```suggestion
        enable = lib.mkOption {
```

would be more consistent with other modules
