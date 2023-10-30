From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Mon, 30 Oct 2023 10:59:17 +0000
Message-ID: <264331.rc1376023710@nixpkgs.nixlore.dev>
In-Reply-To: <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1376023710
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,325 @@
> [...]
> +
> +    storeDir = mkOption {
> +      type = types.str;
> +      default = "/gnu/store";
> +      defaultText = "/gnu/store";
> +      description = ''
> +        The store directory where the Guix service will serve to/from. Take
> +        note Guix cannot take advantage of substitutes if you set it other than

```suggestion
        note Guix cannot take advantage of substitutes if you set it something other than
```
