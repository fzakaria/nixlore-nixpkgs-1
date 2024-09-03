From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Tue, 03 Sep 2024 20:51:06 +0000
Message-ID: <337542.rc1742677415@nixpkgs.nixlore.dev>
In-Reply-To: <337542.patch.472414727c9a@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.patch.472414727c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1742677415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    homepage = "https://github.com/mlodewijck/pyunormalize/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hellwolf ];
> +    longDescription = ''
> +      Unicode normalization forms (NFC, NFKC, NFD, NFKD).
> +      A library independent from the Python core Unicode database.
> +      This library supports version 15.1 of the Unicode Standard.
> +    '';

I think we can drop this
