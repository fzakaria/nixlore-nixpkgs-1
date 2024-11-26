From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Tue, 26 Nov 2024 17:19:41 +0000
Message-ID: <359102.rc1858952999@nixpkgs.nixlore.dev>
In-Reply-To: <359102.rc1858070598@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev> <359102.rc1858070598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#discussion_r1858952999
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,68 +1,68 @@
> [...]
> -     # Required
> -     name = "Your name";
> +  ```nix
> +  handle = {
> +    # Required
> +    name = "Your name";
>  
> -     # Optional, but at least one of email, matrix or githubId must be given

Looks like I was using the wrong nixfmt.
