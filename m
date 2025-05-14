From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wally: init at 0.3.2
Date: Wed, 14 May 2025 01:02:59 +0000
Message-ID: <406812.rc2087856637@nixpkgs.nixlore.dev>
In-Reply-To: <406812.patch.8f971720cc82@nixpkgs.nixlore.dev>
References: <406812@nixpkgs.nixlore.dev> <406812.patch.8f971720cc82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406812#discussion_r2087856637
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wally/package.nix b/pkgs/by-name/wa/wally/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  # https://github.com/UpliftGames/wally/issues/223
> +  cargoPatches = [ ./Cargo.lock.patch ];
> +  cargoHash = "sha256-5Lfs5GlOPxvltFpbgPBhStWxPGqv8nYpY/WC2ABtea0=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

```suggestion

```
this line isn't required and imo you don't have to remove it but some reviewers will ask you to
