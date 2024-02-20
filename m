From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samdump2: init at 3.0.0
Date: Tue, 20 Feb 2024 20:09:41 +0000
Message-ID: <290251.rc1496428569@nixpkgs.nixlore.dev>
In-Reply-To: <290251.patch.c1eb929a3b60@nixpkgs.nixlore.dev>
References: <290251@nixpkgs.nixlore.dev> <290251.patch.c1eb929a3b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290251#discussion_r1496428569
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samdump2/package.nix b/pkgs/by-name/sa/samdump2/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  version = "3.0.0";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/ophcrack/samdump2/${finalAttrs.version}/samdump2-${finalAttrs.version}.tar.bz2";
> +    hash = "sha256-YCZZrzDFZXUPoBZQ4KIj0mNVtd+Y8vvDDjpsWT7U5SY=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config which ];
```
