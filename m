From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.wrapFish: document with doc-comments
Date: Thu, 22 Jan 2026 11:51:23 +0000
Message-ID: <351645.rc2716582737@nixpkgs.nixlore.dev>
In-Reply-To: <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
References: <351645@nixpkgs.nixlore.dev> <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351645#discussion_r2716582737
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

```suggestion
    Creates a wrapped fish shell binary. 
    
    Plugins, completions, ... can be sourced from the given arguments. #<- refer to arguments? I don't see 'paths'
    
    This provides a convenient way to test fish plugins and scripts
    without having to alter the environment.
```
Suggestions:

- Present tense active voice. (Say, what the function does) According to our documentation contributing guide ;)
- Break the into sentence in two parts to make it easier to read
  - 1. What the function does
  - 2. What can be customized
