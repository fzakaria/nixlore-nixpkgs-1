From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microfetch: init at 0.3.3
Date: Tue, 06 Aug 2024 18:15:03 +0000
Message-ID: <332340.rc1705938646@nixpkgs.nixlore.dev>
In-Reply-To: <332340.rc1705892175@nixpkgs.nixlore.dev>
References: <332340@nixpkgs.nixlore.dev> <332340.rc1705892175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332340#discussion_r1705938646
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-J+S6XIMUcWj4jXABQinEDx6dRG5Byc2UxJoKj2y1tQU=";
> +
> +  meta = {
> +    description = "Microscopic fetch script in Rust, for NixOS systems";
> +    homepage = "https://github.com/NotAShelf/microfetch";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ nydragon ];
> +    mainProgram = "microfetch";

Fixed :+1:
