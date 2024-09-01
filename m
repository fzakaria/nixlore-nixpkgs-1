From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Color transformation language init
Date: Sun, 01 Sep 2024 19:08:50 +0000
Message-ID: <338697.rc1740179311@nixpkgs.nixlore.dev>
In-Reply-To: <338697.patch.13995fbc6868@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev> <338697.patch.13995fbc6868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697#discussion_r1740179311
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -92,6 +92,12 @@ lib.mapAttrs mkLicense ({
>      free = false;
>    };
>  
> +  ampas = {
> +    fullName = "Academy of Motion Picture Arts and Sciences BSD";
> +    url = "https://spdx.org/licenses/AMPAS.html";
> +    free = true;

```suggestion
    spdxId = "AMPAS";
    fullName = "Academy of Motion Picture Arts and Sciences BSD";
```
