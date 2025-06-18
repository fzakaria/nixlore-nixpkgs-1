From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-openpgp-card: init at 0.1.1
Date: Wed, 18 Jun 2025 19:03:38 +0000
Message-ID: <417923.rc2155296160@nixpkgs.nixlore.dev>
In-Reply-To: <417923.patch.6514e0d864b5@nixpkgs.nixlore.dev>
References: <417923@nixpkgs.nixlore.dev> <417923.patch.6514e0d864b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417923#discussion_r2155296160
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix b/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  cargoHash = "sha256-YZGrEO6SOS0Kir+1d8shf54420cYjvcfKYS+T2NlEug=";
> +
> +  buildInputs = [ pcsclite ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = {
> +    description = "Age plugin for using ed25519 on OpenPGP Card devices (Yubikeys, Nitrokeys).";

```suggestion
    description = "Age plugin for using ed25519 on OpenPGP Card devices (Yubikeys, Nitrokeys)";
```
