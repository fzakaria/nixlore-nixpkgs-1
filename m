From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmate: init at 0.3.1
Date: Mon, 23 Jun 2025 12:32:30 +0000
Message-ID: <417473.rc2161512758@nixpkgs.nixlore.dev>
In-Reply-To: <417473.rc2161196267@nixpkgs.nixlore.dev>
References: <417473@nixpkgs.nixlore.dev> <417473.rc2161196267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417473#discussion_r2161512758
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziina/package.nix b/pkgs/by-name/zi/ziina/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "ziina";
> +  version = "0.2.2";

Renamed package name and updated version
