From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Thu, 14 Dec 2023 08:48:20 +0000
Message-ID: <274179.rc1426413651@nixpkgs.nixlore.dev>
In-Reply-To: <274179.patch.f86c34ce148a@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev> <274179.patch.f86c34ce148a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#discussion_r1426413651
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -120,6 +151,64 @@ rec {
>        else result);
>  
>  
> +  /* Call the function in the file `fn` with the required
> +    arguments automatically.  This should be preferred over callPackage
> +    when the result does not need to expose a .override function.  The function

```suggestion
    when the result is not a derivation.  The function
```

Not sure which wording is more accurate or succinct
