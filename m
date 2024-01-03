From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Wed, 03 Jan 2024 23:21:04 +0000
Message-ID: <274179.rc1441083198@nixpkgs.nixlore.dev>
In-Reply-To: <274179.rc1428813296@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev> <274179.rc1428813296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#discussion_r1441083198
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

How about:
```suggestion
  /* Call the function or file containing a function with the required
```
