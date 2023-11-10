From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwsafe-cli: init at 0.2.2beta
Date: Fri, 10 Nov 2023 09:39:52 +0000
Message-ID: <265393.rc1389148997@nixpkgs.nixlore.dev>
In-Reply-To: <265393.patch.6ed81b65e2db@nixpkgs.nixlore.dev>
References: <265393@nixpkgs.nixlore.dev> <265393.patch.6ed81b65e2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265393#discussion_r1389148997
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwsafe-cli/package.nix b/pkgs/by-name/pw/pwsafe-cli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    repo = "pwsafe";
> +    rev = "4bf61c5e7a5ce11cb30cd4cc4ce10291ee12ded9";
> +    hash = "sha256-SXYN1aHuLwOvvqTSGZgFeVrAFBCRwYd3qpcnsc/VcXw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake

Can we use `autoreconfHook`?
https://nixos.org/manual/nixpkgs/stable/#setup-hook-autoconf
