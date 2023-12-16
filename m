From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Sat, 16 Dec 2023 13:42:11 +0000
Message-ID: <274179.rc1428813296@nixpkgs.nixlore.dev>
In-Reply-To: <274179.patch.f86c34ce148a@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev> <274179.patch.f86c34ce148a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#discussion_r1428813296
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -120,6 +151,64 @@ rec {
>        else result);
>  
>  
> +  /* Call the function in the file `fn` with the required

This may be a bit confusing since it's (1) named `fn` and (2) can be a function instead of a file.
