From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key-rack: init at 0.4.0
Date: Sat, 06 Jul 2024 10:30:52 +0000
Message-ID: <321743.rc1667345688@nixpkgs.nixlore.dev>
In-Reply-To: <321743.patch.94b35a21e342@nixpkgs.nixlore.dev>
References: <321743@nixpkgs.nixlore.dev> <321743.patch.94b35a21e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321743#discussion_r1667345688
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/key-rack/package.nix b/pkgs/by-name/ke/key-rack/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "sophie-h";
> +    repo = "key-rack";
> +    rev = "d6081b814ee2f91bc3d49734aeebcf7f512ac19a";
> +    hash = "sha256-apAvethMUpsosKxk2DT310AIjsF755u36xm3cMYpRaM=";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs {,.}*

```suggestion
    patchShebangs --build build-aux/{checks.sh,read-manifest.py}
```
