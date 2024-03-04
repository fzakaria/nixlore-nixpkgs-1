From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-agecrypt: init at unstable-2023-07-14
Date: Mon, 04 Mar 2024 22:53:33 +0000
Message-ID: <293046.rc1511900438@nixpkgs.nixlore.dev>
In-Reply-To: <293046.patch.a402b1c53d62@nixpkgs.nixlore.dev>
References: <293046@nixpkgs.nixlore.dev> <293046.patch.a402b1c53d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293046#discussion_r1511900438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-agecrypt/package.nix b/pkgs/by-name/gi/git-agecrypt/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config git ];
> +
> +  buildInputs = [ libgit2 zlib ] ++ lib.optional stdenv.isDarwin Security;
> +
> +
> +  meta = with lib; {
> +    description = "An alternative to git-crypt using age instead of GPG.";

```suggestion
    description = "Alternative to git-crypt using age instead of GPG";
```
