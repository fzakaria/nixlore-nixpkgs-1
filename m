From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Wed, 03 Jan 2024 23:16:35 +0000
Message-ID: <274179.rc1441080163@nixpkgs.nixlore.dev>
In-Reply-To: <274179.rc1428813296@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev> <274179.rc1428813296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#discussion_r1441080163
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

would `file or fn` be better?
