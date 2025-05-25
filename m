From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glight: init at 0.9.2
Date: Sun, 25 May 2025 18:25:18 +0000
Message-ID: <410800.rc2106273309@nixpkgs.nixlore.dev>
In-Reply-To: <410800.rc2106272904@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev> <410800.rc2106272904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800#discussion_r2106273309
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glight/package.nix b/pkgs/by-name/gl/glight/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  boost,
> +
> +  gsettings-desktop-schemas,
> +}:
> +let
> +  version = "0.9.2";
> +in
> +stdenv.mkDerivation {

It's discouraged: https://github.com/NixOS/nixpkgs/issues/310373
