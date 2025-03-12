From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyoxigraph: init at 0.4.5
Date: Wed, 12 Mar 2025 22:26:26 +0000
Message-ID: <368568.rc1992380341@nixpkgs.nixlore.dev>
In-Reply-To: <368568.patch.0ff0d67f47aa@nixpkgs.nixlore.dev>
References: <368568@nixpkgs.nixlore.dev> <368568.patch.0ff0d67f47aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368568#discussion_r1992380341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyoxigraph/default.nix b/pkgs/development/python-modules/pyoxigraph/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/oxigraph/oxigraph";
> +    description = "SPARQL graph database";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +    ];

This is basically unix aka the default so we can omit this.
