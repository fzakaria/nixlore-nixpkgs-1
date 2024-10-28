From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyditz: fix build
Date: Mon, 28 Oct 2024 07:44:38 +0000
Message-ID: <351822.rc1818512195@nixpkgs.nixlore.dev>
In-Reply-To: <351822.patch.ce50474f660b@nixpkgs.nixlore.dev>
References: <351822@nixpkgs.nixlore.dev> <351822.patch.ce50474f660b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351822#discussion_r1818512195
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyditz/package.nix b/pkgs/by-name/py/pyditz/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cerberus
> +  ];
> +
> +  meta = {
> +    homepage = "https://pypi.org/project/pyditz/";
> +    description = "Drop-in replacement for the Ditz distributed issue tracker";
> +    maintainers = with lib.maintainers; [ ilikeavocadoes ];
> +    license = lib.licenses.lgpl2;

See https://hg.sr.ht/~zondo/pyditz/browse/setup.cfg?rev=tip#L18

```suggestion
    license = lib.licenses.lgpl2Plus;
```
