From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 20:51:40 +0000
Message-ID: <340452.rc1755589595@nixpkgs.nixlore.dev>
In-Reply-To: <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1755589595
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -113,920 +113,950 @@ Now that this is out of the way. To add a package to Nixpkgs:
> [...]
> +##### Reviewed points
>  
> -  - `applications/file-managers` (e.g. `mc` or `ranger` or `pcmanfm`)
> +- [ ] package path fits guidelines
> +- [ ] package name fits guidelines
> +- [ ] package version fits guidelines
> +- [ ] package builds on ARCHITECTURE
> +- [ ] executables tested on ARCHITECTURE

```suggestion
- [ ] executables are tested on ARCHITECTURE
```
