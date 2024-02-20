From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: 1.1.20 -> 1.1.21
Date: Tue, 20 Feb 2024 02:51:21 +0000
Message-ID: <290088.rc1495181935@nixpkgs.nixlore.dev>
In-Reply-To: <290088.patch.d1da81a8e844@nixpkgs.nixlore.dev>
References: <290088@nixpkgs.nixlore.dev> <290088.patch.d1da81a8e844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290088#discussion_r1495181935
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
> @@ -7,11 +7,11 @@
> [...]
> -  version = "1.1.20";
> +  version = "1.1.21";
>  
>    src = fetchzip {
> -    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-1.1.20.tgz";
> -    sha256 = "1iykx1lrsd09z3jbykspjgibsbpcgrw5b60dmpzcc1i4fr0zpnz9";
> +    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-1.1.21.tgz";
> +    sha256 = "0iwapln36dxa17hbl38vb3hmx6ijckf0psmf16mri4iq3x3749r9";

```suggestion
    hash = "0iwapln36dxa17hbl38vb3hmx6ijckf0psmf16mri4iq3x3749r9";
```
