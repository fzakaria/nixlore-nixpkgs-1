From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Thu, 15 May 2025 15:13:48 +0000
Message-ID: <402220.rc2091427223@nixpkgs.nixlore.dev>
In-Reply-To: <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev> <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#discussion_r2091427223
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +      filelock
> +      pillow
> +      psutil
> +      pygobject3
> +      pynput
> +      requests
> +      vdf
> +    ]

```suggestion
    (with python3Packages;
    [
      filelock
      pillow
      psutil
      pygobject3
      pynput
      requests
      vdf
    ])
```
Otherwise `with` applies to the second list (although in this case it has no effect).
