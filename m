From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alisthelper: init at 0.2.0-unstable-2025-01-04
Date: Sun, 06 Apr 2025 00:39:47 +0000
Message-ID: <396137.rc2030002404@nixpkgs.nixlore.dev>
In-Reply-To: <396137.patch.10b458f3464d@nixpkgs.nixlore.dev>
References: <396137@nixpkgs.nixlore.dev> <396137.patch.10b458f3464d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396137#discussion_r2030002404
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alisthelper/package.nix b/pkgs/by-name/al/alisthelper/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Designed to simplify the use of the desktop version of alist";
> +    homepage = "https://github.com/Xmarmalade/alisthelper";
> +    mainProgram = "alisthelper";
> +    license = with lib.licenses; [ gpl3Plus ];

nit: i really dislike single license packages using the with format and not
```
license = lib.licenses.gpl3Plus;
```
