From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabiew: init at 0.3.4
Date: Sun, 09 Jun 2024 15:58:43 +0000
Message-ID: <315711.rc1632337156@nixpkgs.nixlore.dev>
In-Reply-To: <315711.rc1632327319@nixpkgs.nixlore.dev>
References: <315711@nixpkgs.nixlore.dev> <315711.rc1632327319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315711#discussion_r1632337156
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabiew/package.nix b/pkgs/by-name/ta/tabiew/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      "Lightweight, terminal-based application to view and query delimiter separated value formatted documents, such as CSV and TSV files";
> +    homepage = "https://github.com/shshemi/tabiew";
> +    changelog = "https://github.com/shshemi/tabiew/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "tw";
> +    maintainers = with lib.maintainers; [ anas ];
> +    platforms = with lib.platforms; unix ++ windows;
> +    broken = stdenv.isDarwin; # needing some apple_sdk packages

Don't we need any `apple_sdk` packages?
