From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustical: init at 0.4.11
Date: Mon, 07 Jul 2025 17:12:33 +0000
Message-ID: <422997.rc2190662347@nixpkgs.nixlore.dev>
In-Reply-To: <422997.rc2189455014@nixpkgs.nixlore.dev>
References: <422997@nixpkgs.nixlore.dev> <422997.rc2189455014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422997#discussion_r2190662347
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-QWuJKEc6hBA2rdbaqdhrah+WyRwVd91Y8/BIOaKlW28=";
> +  };
> +
> +  cargoHash = "sha256-dQF+6my+TxZ6niFO5OnLXcPt0LGEymaXE9NqZWU5HJk=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    perl

Like this?
