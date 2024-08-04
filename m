From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mapcache: 1.14.0 -> 1.14.1
Date: Sun, 04 Aug 2024 21:07:04 +0000
Message-ID: <332118.rc1703396959@nixpkgs.nixlore.dev>
In-Reply-To: <332118.patch.68d36ee87be5@nixpkgs.nixlore.dev>
References: <332118@nixpkgs.nixlore.dev> <332118.patch.68d36ee87be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332118#discussion_r1703396959
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapcache/package.nix b/pkgs/by-name/ma/mapcache/package.nix
> @@ -1,17 +1,17 @@
> [...]
> +  version = "1.14.1";
>  
>    src = fetchFromGitHub {
>      owner = "MapServer";
>      repo = pname;
>      rev = "rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
> -    sha256 = "sha256-+QP4xXhP+MNqnhMUtMdtKrcuJ0M2BXWu3mbxXzj5ybc=";
> +    sha256 = "sha256-AwdZdOEq9SZ5VzuBllg4U1gdVxZ9IVdqiDrn3QuRdCk=";

```suggestion
    hash = "sha256-AwdZdOEq9SZ5VzuBllg4U1gdVxZ9IVdqiDrn3QuRdCk=";
```
