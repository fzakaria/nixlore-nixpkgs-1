From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Mon, 11 Mar 2024 09:27:40 +0000
Message-ID: <294931.rc1519389595@nixpkgs.nixlore.dev>
In-Reply-To: <294931.patch.9b5f5844404f@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev> <294931.patch.9b5f5844404f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#discussion_r1519389595
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cmake
> +    pkg-config
> +    installShellFiles
> +  ];
> +  buildInputs = [
> +    oniguruma
> +  #  libsass
> +  ] ++ lib.optionals stdenv.isDarwin [

This option is now empty so not used anymore.
