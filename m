From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unicon: 11.7 -> 13.2-unstable-2025-06-02
Date: Wed, 25 Jun 2025 06:53:05 +0000
Message-ID: <415118.rc2165938527@nixpkgs.nixlore.dev>
In-Reply-To: <415118.patch.97cdbe833291@nixpkgs.nixlore.dev>
References: <415118@nixpkgs.nixlore.dev> <415118.patch.97cdbe833291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415118#discussion_r2165938527
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicon-lang/package.nix b/pkgs/by-name/un/unicon-lang/package.nix
> @@ -1,66 +1,67 @@
> [...]
> +  meta = {
>      description = "Very high level, goal-directed, object-oriented, general purpose applications language";
>      maintainers = [ ];
> -    platforms = platforms.linux;
> -    license = licenses.gpl2;
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2;
>      homepage = "http://unicon.org";

```suggestion
    homepage = "http://www.unicon.org";
```
