From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-idzip init at 0.3.9
Date: Mon, 19 Feb 2024 10:07:52 +0000
Message-ID: <289044.rc1494306978@nixpkgs.nixlore.dev>
In-Reply-To: <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
References: <289044@nixpkgs.nixlore.dev> <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289044#discussion_r1494306978
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-idzip/default.nix b/pkgs/development/python-modules/python-idzip/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    hash = "sha256-ChzwC/Afn0qeo5anq4anIu2eI9i6XDnSvB7jAwY7rSw=";
> +  };
> +
> +  patches = [
> +    # fix collision
> +    (fetchpatch {
> +      name = "fix-bin-folder-collisions.patch";
> +      url = "https://github.com/ViZiD/python-idzip/commit/cdb405d3ecca5845a10ce7503f477a4ee6d8db65.patch";

The patch should come from https://github.com/bauman/python-idzip not a fork. It also helps if the URL to the PR is added to keep track if the patch was merged.
