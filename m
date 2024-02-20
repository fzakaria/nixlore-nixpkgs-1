From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samdump2: init at 3.0.0
Date: Tue, 20 Feb 2024 21:59:01 +0000
Message-ID: <290251.rc1496581851@nixpkgs.nixlore.dev>
In-Reply-To: <290251.patch.c1eb929a3b60@nixpkgs.nixlore.dev>
References: <290251@nixpkgs.nixlore.dev> <290251.patch.c1eb929a3b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290251#discussion_r1496581851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samdump2/package.nix b/pkgs/by-name/sa/samdump2/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "INSTALL=${coreutils}/bin/install"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Dump password hashes from a Windows NT/2k/XP installation";
> +    mainProgram = "samdump2";
> +    homepage = "https://sourceforge.net/projects/ophcrack/files/samdump2";
> +    license = with licenses; [ gpl1Plus openssl ];

```suggestion
    license =  licenses.gpl2Plus;
```
