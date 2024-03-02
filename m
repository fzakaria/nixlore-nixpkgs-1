From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nc4nix: unstable-2023-11-06 -> 0-unstable-2024-03-01
Date: Sat, 02 Mar 2024 01:50:29 +0000
Message-ID: <292528.rc1509812867@nixpkgs.nixlore.dev>
In-Reply-To: <292528.patch.5b8aee4f0cee@nixpkgs.nixlore.dev>
References: <292528@nixpkgs.nixlore.dev> <292528.patch.5b8aee4f0cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292528#discussion_r1509812867
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nc4nix/default.nix b/pkgs/development/tools/nc4nix/default.nix
> @@ -8,37 +8,21 @@
>  
>  buildGoModule {
>    pname = "nc4nix";
> -  version = "unstable-2023-11-06";
> +  version = "unstable-2024-03-01";

```suggestion
  version = "0-unstable-2024-03-01";
```

version numbers must start with a digit
