From: "nyukuru" <nyukuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 06:51:31 +0000
Message-ID: <402086.rc2062996906@nixpkgs.nixlore.dev>
In-Reply-To: <402086.rc2062870002@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.rc2062870002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2062996906
X-GitHub-Login: nyukuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A configuration as code language with rich validation and tooling.";

This change is to comply with the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-description)
