From: "acpuchades" <acpuchades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plink-ng2: init at 2.0.0-a.6.12
Date: Sat, 26 Apr 2025 15:08:55 +0000
Message-ID: <402038.rc2061395453@nixpkgs.nixlore.dev>
In-Reply-To: <402038@nixpkgs.nixlore.dev>
References: <402038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402038#discussion_r2061395453
X-GitHub-Login: acpuchades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plink2/package.nix b/pkgs/by-name/pl/plink2/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    mkdir -p $out/bin
> +    cp plink2 $out/bin
> +  '';
> +
> +  meta = {
> +    description = "Free & open-source whole genome association analysis toolset.";
> +    homepage = "https://www.cog-genomics.org/plink2";
> +    license = lib.licenses.gpl3;

Thank you @emaryn for spotting that!
