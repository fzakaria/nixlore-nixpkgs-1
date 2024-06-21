From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: init at 0.11.0
Date: Fri, 21 Jun 2024 21:54:37 +0000
Message-ID: <321580.rc1649459472@nixpkgs.nixlore.dev>
In-Reply-To: <321580.patch.ff0671b1c457@nixpkgs.nixlore.dev>
References: <321580@nixpkgs.nixlore.dev> <321580.patch.ff0671b1c457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321580#discussion_r1649459472
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +          lib.makeBinPath [
> +            git
> +            man-db
> +            openssh
> +            xdg-utils
> +          ]
> +        }"
> +    done

I doubt that all of these make sense, as probably not all of them are required. Did you check?
