From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-idzip init at 0.3.9
Date: Thu, 15 Feb 2024 15:04:33 +0000
Message-ID: <289044.rc1491158166@nixpkgs.nixlore.dev>
In-Reply-To: <289044.rc1491066731@nixpkgs.nixlore.dev>
References: <289044@nixpkgs.nixlore.dev> <289044.rc1491066731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289044#discussion_r1491158166
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-idzip/default.nix b/pkgs/development/python-modules/python-idzip/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "python-idzip";
> +    rev = "${version}";
> +    hash = "sha256-ChzwC/Afn0qeo5anq4anIu2eI9i6XDnSvB7jAwY7rSw=";
> +  };
> +
> +  patches = [
> +    # fix collision
> +    ./patches/fix-bin-folder-collisions.patch

> Please upstream the patch. This way other distribution could benefit from it.

I used fetchpatch 
is that what I need?
