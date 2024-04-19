From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Fri, 19 Apr 2024 16:39:49 +0000
Message-ID: <305132.rc1572644437@nixpkgs.nixlore.dev>
In-Reply-To: <305132.rc1572637690@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.rc1572637690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1572644437
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,403 @@
> [...]
> +    [
> +      xml
> +      mbstring
> +    ]
> +    ++ enabled
> +  );
> +
> +  phpFile = x: "<?php\n" + x;

According to [PHP docs](https://www.php.net/manual/en/language.basic-syntax.phptags.php), "If a file contains only PHP code, it is preferable to omit the PHP closing tag at the end of the file."
