From: "Rixxc" <Rixxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oqs-provider: init at 0.6.1
Date: Mon, 15 Jul 2024 07:44:03 +0000
Message-ID: <326373.rc1677426285@nixpkgs.nixlore.dev>
In-Reply-To: <326373.rc1676796703@nixpkgs.nixlore.dev>
References: <326373@nixpkgs.nixlore.dev> <326373.rc1676796703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326373#discussion_r1677426285
X-GitHub-Login: Rixxc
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

You're right with that. I thought liboqs is x86 only, but I was mistaken.
