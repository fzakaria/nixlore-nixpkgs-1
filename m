From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: add rutabaga support (using releases)
Date: Sun, 07 Jan 2024 09:04:52 +0000
Message-ID: <279205.rc1443965021@nixpkgs.nixlore.dev>
In-Reply-To: <279205.patch.28257606653c@nixpkgs.nixlore.dev>
References: <279205@nixpkgs.nixlore.dev> <279205.patch.28257606653c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279205#discussion_r1443965021
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rutabaga_gfx/default.nix b/pkgs/development/libraries/rutabaga_gfx/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cd rutabaga_gfx/ffi
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://crosvm.dev/book/appendix/rutabaga_gfx.html";
> +    description = "cross-platform abstraction for GPU and display virtualization";
> +    license = licenses.bsd3;
> +    mantainers = with maintainers; [ qyliss ];

```suggestion
    maintainers = with maintainers; [ qyliss ];
```
