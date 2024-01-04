From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keep-sorted: init at 0.2.0
Date: Thu, 04 Jan 2024 10:33:35 +0000
Message-ID: <278549.rc1441587483@nixpkgs.nixlore.dev>
In-Reply-To: <278549.patch.b3a40682b173@nixpkgs.nixlore.dev>
References: <278549@nixpkgs.nixlore.dev> <278549.patch.b3a40682b173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278549#discussion_r1441587483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  checkFlags = [
> +    # Test tries to find files using git
> +    "-skip=^TestGoldens"
> +  ];
> +
> +  meta = {
> +    description = "language-agnostic formatter that sorts lines between two markers in a larger file";

```suggestion
    description = "Language-agnostic formatter that sorts lines between two markers in a larger file";
```
