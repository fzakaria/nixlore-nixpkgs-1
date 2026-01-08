From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.29 -> 0.7.35
Date: Thu, 08 Jan 2026 20:31:49 +0000
Message-ID: <405372.rc2673798511@nixpkgs.nixlore.dev>
In-Reply-To: <405372.patch.6e6497aaf3bb@nixpkgs.nixlore.dev>
References: <405372@nixpkgs.nixlore.dev> <405372.patch.6e6497aaf3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405372#discussion_r2673798511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
> @@ -7,26 +7,30 @@
> [...]
>  
> -  npmDepsHash = "sha256-WJ5HVVa4rEOsvr52L/OGk+vlxRiKLJTxWmUnpN1FnbY=";
> +  npmDepsHash = "sha256-X2dG75fpeXeU40wb22KAI7tDBybFwWUpKVj0Mlo3xhc=";
>  
>    patches = [
>      # Since version 0.7.28, package-lock is not updated properly so this patch update it to be able to build the package
>      # This patch will probably be removed in the next version
>      # If it does not build without it, you just need to do a npm update in the antares project and copy the patch

```suggestion
    # If it does not build without it, you just need to do a npm update in the antares project and copy the patch
    # https://github.com/antares-sql/antares/pull/1005
```
