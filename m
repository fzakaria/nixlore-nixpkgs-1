From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wild: init at 0.5.0
Date: Mon, 02 Jun 2025 02:18:04 +0000
Message-ID: <412558.rc2119877103@nixpkgs.nixlore.dev>
In-Reply-To: <412558.patch.45cebcb0132b@nixpkgs.nixlore.dev>
References: <412558@nixpkgs.nixlore.dev> <412558.patch.45cebcb0132b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412558#discussion_r2119877103
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wild/package.nix b/pkgs/by-name/wi/wild/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    description = "Fast linker for Linux";
> +    homepage = "https://github.com/davidlattimore/wild";
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.asl20
> +    ];
> +    maintainers = [ lib.maintainers.theoparis ];
> +    platforms = lib.platforms.linux;

missing `mainProgram`?
