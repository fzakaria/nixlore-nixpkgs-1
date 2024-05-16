From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Thu, 16 May 2024 09:53:36 +0000
Message-ID: <311299.rc1603024612@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1602978628@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1602978628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1603024612
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -146,6 +146,27 @@ have a predefined type and string generator already declared under
> [...]
>  
> +`pkgs.formats.php { finalVariable }` []{#pkgs-formats-php}
> +
> +:   A function taking an attribute set with values
> +
> +    `finalVariable`
> +
> +    :   The variable that will store generated expression (usually `$config`). If set to `null`, generated expression will contain `return`.

I've changed code to remove requirement of `$`.
