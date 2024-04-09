From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insync-nautilus: init at 3.8.7.50516
Date: Tue, 09 Apr 2024 06:45:18 +0000
Message-ID: <302422.rc1557020174@nixpkgs.nixlore.dev>
In-Reply-To: <302422.patch.1d0d67d4d4ce@nixpkgs.nixlore.dev>
References: <302422@nixpkgs.nixlore.dev> <302422.patch.1d0d67d4d4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302422#discussion_r1557020174
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
> @@ -119,4 +100,26 @@ in buildFHSEnv {
>    unshareCgroup = false;
>  
>    dieWithParent = true;
> +
> +  meta = with lib; {
> +    platforms = ["x86_64-linux"];

```suggestion
    platforms = [ "x86_64-linux" ];
```
nit
