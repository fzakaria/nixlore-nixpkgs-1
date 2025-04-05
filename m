From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textcompare: init at 0.1.2
Date: Sat, 05 Apr 2025 12:35:02 +0000
Message-ID: <396190.rc2029858665@nixpkgs.nixlore.dev>
In-Reply-To: <396190@nixpkgs.nixlore.dev>
References: <396190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396190#discussion_r2029858665
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/text-compare/package.nix b/pkgs/by-name/te/text-compare/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'io.github.josephmawa.TextCompare';" $out/bin/io.github.josephmawa.TextCompare
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {

Why change that?
