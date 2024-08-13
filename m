From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Tue, 13 Aug 2024 23:28:39 +0000
Message-ID: <333058.rc1716093385@nixpkgs.nixlore.dev>
In-Reply-To: <333058.rc1714000425@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev> <333058.rc1714000425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#discussion_r1716093385
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/krb5/default.nix b/pkgs/development/python-modules/krb5/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-cSugkvvjoo7BiCC7Gx7SzBA3t1xccDP5cMaoyXu9Egk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cython

Done.
