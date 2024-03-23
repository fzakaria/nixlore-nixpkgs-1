From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redlib: init at 0.31.0
Date: Sat, 23 Mar 2024 11:04:04 +0000
Message-ID: <292645.rc1536614504@nixpkgs.nixlore.dev>
In-Reply-To: <292645.patch.161bec729615@nixpkgs.nixlore.dev>
References: <292645@nixpkgs.nixlore.dev> <292645.patch.161bec729615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292645#discussion_r1536614504
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +  };
> +
> +  passthru.tests = {
> +    inherit (nixosTests) redlib;
> +  };
> +
> +  meta = {

Missing `meta.mainProgram`
