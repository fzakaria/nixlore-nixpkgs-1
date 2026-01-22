From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.wrapFish: document with doc-comments
Date: Thu, 22 Jan 2026 11:52:51 +0000
Message-ID: <351645.rc2716587637@nixpkgs.nixlore.dev>
In-Reply-To: <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
References: <351645@nixpkgs.nixlore.dev> <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351645#discussion_r2716587637
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
> @@ -6,6 +6,93 @@
>  }:
>  
>  lib.makeOverridable (
> +  /**
> +    Create a wrapped fish shell binary with some plugins, completions,
> +    configuration snippets and functions sourced from the given paths.
> +    This provides a convenient way to test fish plugins and scripts

I don't use `wrapFish` but this seems like a secondary purpose.

Isn't the main purpose for example:

 ```suggestion
    This provides a convenient way to create a customized fish environment
```
