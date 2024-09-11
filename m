From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 21:17:08 +0000
Message-ID: <340452.rc1755637924@nixpkgs.nixlore.dev>
In-Reply-To: <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1755637924
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -113,920 +113,950 @@ Now that this is out of the way. To add a package to Nixpkgs:
> [...]
> +```nix
> +{
> +  patches = [ ./0001-changes.patch ];
> +}
> +```
>  
> -<list of the scanned Nixpkgs versions>
> +If you do need to do create this sort of patch file, one way to do so is with git:

```suggestion
If you do need to create this sort of patch file, one way to do so is with git:
```
