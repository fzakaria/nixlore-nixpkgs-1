From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfixadmin: 3.3.13 -> 3.3.15
Date: Mon, 17 Feb 2025 03:56:17 +0000
Message-ID: <367821.rc1957549086@nixpkgs.nixlore.dev>
In-Reply-To: <367821.patch.e8c99baedce6@nixpkgs.nixlore.dev>
References: <367821@nixpkgs.nixlore.dev> <367821.patch.e8c99baedce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367821#discussion_r1957549086
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "3.3.15";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "${pname}-${version}";
> -    sha256 = "sha256-46bc34goAcRvaiyW7z0AvIcd8n61TL6vgLQ+y7nNKBQ=";
> +    sha256 = "sha256-dKdJS9WQ/pPYITP53/Aynls8ZgVF7tAqL9gQEw+u8TM=";

```suggestion
    hash = "sha256-dKdJS9WQ/pPYITP53/Aynls8ZgVF7tAqL9gQEw+u8TM=";
```
