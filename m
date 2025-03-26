From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Wed, 26 Mar 2025 18:31:18 +0000
Message-ID: <393448.rc2014791045@nixpkgs.nixlore.dev>
In-Reply-To: <393448.patch.87abb89f9cfb@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.patch.87abb89f9cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2014791045
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-RtTo/wj4v+jtJ4xZJD0YunKtxT7zZ1esgJOSEtxnLOg=";
> +  };
> +
> +  vendorHash = "sha256-MK7lEBKMVZv4jbYY2Vf0zYjw7YV+13tB0HkO3tCqzEI=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/openpubkey/opkssh";
> +    description = "opkssh (OpenPubkey SSH)";

This description is not sufficient. Someone reading this has no idea what is meant by this.
