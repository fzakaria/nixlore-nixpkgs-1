From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: do not use `--dbpath` arg when `--iac` is set
Date: Tue, 27 Aug 2024 21:11:37 +0000
Message-ID: <337736.rc1733526553@nixpkgs.nixlore.dev>
In-Reply-To: <337736.rc1733330706@nixpkgs.nixlore.dev>
References: <337736@nixpkgs.nixlore.dev> <337736.rc1733330706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337736#discussion_r1733526553
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -2,54 +2,71 @@
> [...]
> +        "x86_64-darwin"
> +        "aarch64-darwin"
> +      ];
> +      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    };
>    };
> +in
> +(writeShellApplication {

I don't really know how to do it, can you show me an example please?
