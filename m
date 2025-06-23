From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.useful-types: init at 0.2.1
Date: Mon, 23 Jun 2025 08:19:14 +0000
Message-ID: <419086.rc2161004249@nixpkgs.nixlore.dev>
In-Reply-To: <419086.rc2160981926@nixpkgs.nixlore.dev>
References: <419086@nixpkgs.nixlore.dev> <419086.rc2160981926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419086#discussion_r2161004249
X-GitHub-Login: different-name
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

Thank you for the review!
I used `sha256` because that is the type of hash provided by pypi on the downloads page

I can use `hash` if that would be preferred, however it would be in the format `sha256-hwoLzI/LfQsvFAVUOMHKt+JI/e2UKwlDpNcBnn+72s0=` instead of using the hash provided by pypi directly

I assumed it would be better to use the hash on the website

Would you be able to clarify please?
