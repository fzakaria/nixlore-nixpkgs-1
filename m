From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Thu, 12 Sep 2024 08:27:28 +0000
Message-ID: <263120.rc1756387507@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.d6f44b234919@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.d6f44b234919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1756387507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspnav/default.nix b/pkgs/development/libraries/libspnav/default.nix
> @@ -1,25 +1,19 @@
> [...]
>    pname = "libspnav";
>  
>    src = fetchFromGitHub {
>      owner = "FreeSpacenav";
>      repo = "libspnav";
> -    rev = "${pname}-${version}";
> -    sha256 = "098h1jhlj87axpza5zgy58prp0zn94wyrbch6x0s7q4mzh7dc8ba";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
