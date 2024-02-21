From: "johannlejeune" <johannlejeune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: 4.4.0 -> 4.5.0
Date: Wed, 21 Feb 2024 13:36:31 +0000
Message-ID: <290398.rc1497569739@nixpkgs.nixlore.dev>
In-Reply-To: <290398.patch.439b5c0fd9da@nixpkgs.nixlore.dev>
References: <290398@nixpkgs.nixlore.dev> <290398.patch.439b5c0fd9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290398#discussion_r1497569739
X-GitHub-Login: johannlejeune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -63,20 +63,21 @@ assert builtins.all
> [...]
> +    sha256 = "sha256-aJ2EXgsS0WUTxMqC1Q+uOWLG8BeuwAyXPmJB/9/NCCU=";
>    };
>  
>    mesonFlags = [
>      "-Dwindows=${withWindowSystem'}"
>      "-Dtest=enabled"
>      "-Dman=enabled"
> +    "-Dfreeimage=disabled"

```suggestion
```
(see previous suggestion)
