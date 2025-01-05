From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Sun, 05 Jan 2025 11:04:24 +0000
Message-ID: <353086.rc1903246918@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832644539@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832644539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1903246918
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-4w/1jWTdQ+Gezt3RARahonrR2YiMxCRcdfK9qbA4Tnc=";
> +  };
> +
> +  nativeBuildInputs = [

I've incorporated this suggested change in 1bae375e38b8f6a0a0da953d2b48ecf2bc629b20 . Therefore I hope, it's merge-ready(er).
