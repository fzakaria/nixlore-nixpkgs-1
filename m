From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.useful-types: init at 0.2.1
Date: Mon, 23 Jun 2025 10:29:01 +0000
Message-ID: <419086.rc2161264355@nixpkgs.nixlore.dev>
In-Reply-To: <419086.rc2160981926@nixpkgs.nixlore.dev>
References: <419086@nixpkgs.nixlore.dev> <419086.rc2160981926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419086#discussion_r2161264355
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/useful-types/default.nix b/pkgs/development/python-modules/useful-types/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "useful-types";
> +  version = "0.2.1";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "useful_types";
> +    sha256 = "870a0bcc8fcb7d0b2f14055438c1cab7e248fded942b0943a4d7019e7fbbdacd";

The convention is 1) to always generate hashes with Nix and 2) to always use `hash` attr (`sha256` is getting deprecated).

Also no need to re-request a review if you haven't pushed any edits, I still get a notification about your reply.
