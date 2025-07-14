From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedify: init at 15.6.4-12495
Date: Mon, 14 Jul 2025 11:35:16 +0000
Message-ID: <415937.rc2204679025@nixpkgs.nixlore.dev>
In-Reply-To: <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
References: <415937@nixpkgs.nixlore.dev> <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415937#discussion_r2204679025
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    dpkg
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    procps
> +    nettools

Oh, the spelling is net-tools. Thank you, good catch.
