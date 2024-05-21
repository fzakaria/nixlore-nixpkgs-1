From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: remove bundled libpng
Date: Tue, 21 May 2024 00:50:11 +0000
Message-ID: <313250.rc1607441888@nixpkgs.nixlore.dev>
In-Reply-To: <313250.patch.c2a63d0466b9@nixpkgs.nixlore.dev>
References: <313250@nixpkgs.nixlore.dev> <313250.patch.c2a63d0466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313250#discussion_r1607441888
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -54,6 +54,9 @@ let
>        # Deleting the bundled library is the simplest way to force it to use our version.
>        rm "$out/lib/vmware/gcc/libstdc++.so.6"
>  
> +      # This bundled version of libpng causes browser issues, and would prevent web-based signon

```suggestion
      # This bundled version of libpng causes browser issues, and would prevent web-based sign-on.
```
