From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmc-cli: init at 1.1.2
Date: Sat, 05 Jul 2025 09:37:50 +0000
Message-ID: <422351.rc2187023894@nixpkgs.nixlore.dev>
In-Reply-To: <422351.patch.903e696f0796@nixpkgs.nixlore.dev>
References: <422351@nixpkgs.nixlore.dev> <422351.patch.903e696f0796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422351#discussion_r2187023894
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmc-cli/package.nix b/pkgs/by-name/tm/tmc-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-2KoHKTN1Jvyvk9ravi0a9D+RIFYa1KmHLJQzKT2iP9A=";
> +
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];
> +

Brought in `versionCheckHook` for this
