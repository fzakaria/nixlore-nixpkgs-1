From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.4.3 -> 0.4.4
Date: Tue, 02 Jul 2024 13:47:19 +0000
Message-ID: <323671.rc1662567723@nixpkgs.nixlore.dev>
In-Reply-To: <323671.patch.b88d703885f3@nixpkgs.nixlore.dev>
References: <323671@nixpkgs.nixlore.dev> <323671.patch.b88d703885f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323671#discussion_r1662567723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -23,23 +23,17 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-I0ASeEjdXyxhz52QisU0q8mIBTKMfjaspJbxRIyOhD4=";
>    };
>  
> -  patches = [
> -    # fixes build failure https://github.com/dino/dino/issues/1576
> -    # backport of https://github.com/dino/dino/commit/657502955567dd538e56f300e075c7db52e25d74
> -    ./fix-compile-new-vala-c.diff

That was forgotten to be removed, #324046
