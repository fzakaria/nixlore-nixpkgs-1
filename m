From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretix.plugins.mollie: init at 2.2.1
Date: Fri, 10 Jan 2025 22:54:12 +0000
Message-ID: <372772.rc1911616535@nixpkgs.nixlore.dev>
In-Reply-To: <372772.patch.2ae93bef2c2c@nixpkgs.nixlore.dev>
References: <372772@nixpkgs.nixlore.dev> <372772.patch.2ae93bef2c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372772#discussion_r1911616535
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretix/plugins/mollie.nix b/pkgs/by-name/pr/pretix/plugins/mollie.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Mollie payments for pretix";
> +    homepage = "https://github.com/pretix/pretix-mollie";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ hexa ];
> +  };

```suggestion
  meta = {
    description = "Mollie payments for pretix";
    homepage = "https://github.com/pretix/pretix-mollie";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ hexa ];
  };
```
