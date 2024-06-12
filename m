From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: unstable-2023-11-29 -> unstable-2024-05-11
Date: Wed, 12 Jun 2024 14:04:59 +0000
Message-ID: <318297.rc1636529377@nixpkgs.nixlore.dev>
In-Reply-To: <318297.patch.32a6be9aaee8@nixpkgs.nixlore.dev>
References: <318297@nixpkgs.nixlore.dev> <318297.patch.32a6be9aaee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318297#discussion_r1636529377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -1,14 +1,20 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "morrownr";
>      repo = "88x2bu-20210702";
> -    rev = "cd2b6cbd9c8fbfebee8a1f28fab8e4434450456c";
> -    sha256 = "sha256-t1lLJSEDzY2zvgcKYaxUq/umrlLpxu4+4zWmG8R0Wz4=";
> +    rev = "62f3a86a2687fe98bd441e0aff5adf87d95c238a";
> +    sha256 = "sha256-gQWk1nhtT0W2dY5uQitWabBGEDfZpmJAoJg+j2ndO00=";


```suggestion
    hash = "sha256-gQWk1nhtT0W2dY5uQitWabBGEDfZpmJAoJg+j2ndO00=";
```
