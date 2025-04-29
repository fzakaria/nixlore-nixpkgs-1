From: "A1egator" <A1egator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Tue, 29 Apr 2025 06:16:42 +0000
Message-ID: <402555.rc2065567826@nixpkgs.nixlore.dev>
In-Reply-To: <402555.rc2065105748@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.rc2065105748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2065567826
X-GitHub-Login: A1egator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      using exact k-mer matches to achieve high accuracy and fast classification speeds.
> +    '';
> +    homepage = "https://ccb.jhu.edu/software/kraken2/";
> +    changelog = "https://github.com/DerrickWood/kraken2/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [
> +      cardealerT

yep :)
