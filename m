From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Wed, 18 Dec 2024 18:08:12 +0000
Message-ID: <344922.rc1890646273@nixpkgs.nixlore.dev>
In-Reply-To: <344922.rc1818084977@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev> <344922.rc1818084977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#discussion_r1890646273
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    homepage = "https://www.sview.ru/en/";
> +    license = with licenses; [
> +      cc-by-40
> +      gpl3Only
> +    ];
> +    maintainers = with maintainers; [ mx2uller ];
> +    mainProgram = "sview";
> +    platforms = platforms.linux;

We can run a nixpkgs-review on nix-community darwin builder on it, so we can at least confirm that it builds on darwin - if we change it to `unix` here.
