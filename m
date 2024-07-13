From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oqs-provider: init at 0.6.1
Date: Sat, 13 Jul 2024 09:37:51 +0000
Message-ID: <326373.rc1676796703@nixpkgs.nixlore.dev>
In-Reply-To: <326373.patch.c6c5e5cd67bf@nixpkgs.nixlore.dev>
References: <326373@nixpkgs.nixlore.dev> <326373.patch.c6c5e5cd67bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326373#discussion_r1676796703
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/open-quantum-safe/oqs-provider";
> +    description = "Open Quantum Safe provider for OpenSSL (3.x)";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rixxc ];
> +    platforms = platforms.x86;

Why x86 only? It builds for me on arm as well.
