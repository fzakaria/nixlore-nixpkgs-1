From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 2.11 -> 2.12
Date: Thu, 28 Dec 2023 10:52:51 +0000
Message-ID: <277243.rc1437558332@nixpkgs.nixlore.dev>
In-Reply-To: <277243.patch.5d0619a22889@nixpkgs.nixlore.dev>
References: <277243@nixpkgs.nixlore.dev> <277243.patch.5d0619a22889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277243#discussion_r1437558332
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -14,23 +14,14 @@
> [...]
>      rev = version;
> -    hash = "sha256-kE9GBVTKNpgEuE9jQ7k85OhEAN3VWgjmAgifvZfq46I=";
> +    hash = "sha256-XlhzPEXYGmJvQ6ZfPK1nxbHibXLdNsDKhZ0UAIRmN6U=";
>    };
>  
> -  patches = [
> -    # Fix unit/test-dpp on aarch64.
> -    (fetchpatch {

optional: fetchpatch can be removed from args
