From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 01:33:35 +0000
Message-ID: <307880.rc1669523781@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.cdf968c68d60@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.cdf968c68d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669523781
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +      repo = "llvm-project";
> +      inherit (appleLlvm) rev hash;
> +    })
> +  ];
> +
> +  patches = [
> +    # Older versions of ld64 may not support `-no_exported_symbols`, so use it only
> +    # when the linker supports it.

```suggestion
    # when the linker supports it. can be dropped once bootstrap tools are updated
```
