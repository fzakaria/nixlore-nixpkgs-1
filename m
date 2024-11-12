From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-typeracer: 2.1.3 -> 2.1.5
Date: Tue, 12 Nov 2024 00:39:20 +0000
Message-ID: <353503.rc1837339666@nixpkgs.nixlore.dev>
In-Reply-To: <353503.patch.713e0ff3c5dc@nixpkgs.nixlore.dev>
References: <353503@nixpkgs.nixlore.dev> <353503.patch.713e0ff3c5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353503#discussion_r1837339666
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminal-typeracer/default.nix b/pkgs/applications/misc/terminal-typeracer/default.nix
> @@ -1,34 +1,43 @@
> [...]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      libiconv
> +      Security
> +    ];
>  
>    OPENSSL_NO_VENDOR = 1;
> -  LIBGIT2_NO_VENDOR = 1;
> +  LIBGIT2_NO_VENDOR = 0;

```suggestion
  LIBGIT2_NO_VENDOR = 0; # FIXME
```
