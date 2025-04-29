From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Tue, 29 Apr 2025 00:21:37 +0000
Message-ID: <402555.rc2065107339@nixpkgs.nixlore.dev>
In-Reply-To: <402555.patch.5b7798d764fb@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.patch.5b7798d764fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2065107339
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installFlags = [ "KRAKEN2_DIR=$(out)" ];
> +
> +  meta = {
> +    description = ''
> +      The second version of the Kraken taxonomic sequence classification system,
> +      using exact k-mer matches to achieve high accuracy and fast classification speeds.
> +    '';

should be longDescription and add a shorted description, see [description guidelines](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)
