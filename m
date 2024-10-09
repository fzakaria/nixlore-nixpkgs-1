From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] double-entry-generator: init at 2.7.1
Date: Wed, 09 Oct 2024 22:54:13 +0000
Message-ID: <347402.rc1794329455@nixpkgs.nixlore.dev>
In-Reply-To: <347402.patch.d1adcbf662b2@nixpkgs.nixlore.dev>
References: <347402@nixpkgs.nixlore.dev> <347402.patch.d1adcbf662b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347402#discussion_r1794329455
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/double-entry-generator/package.nix b/pkgs/by-name/do/double-entry-generator/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rm $out/bin/hack
> +  '';
> +
> +  meta = with lib; {
> +    description = "Rule-based double-entry bookkeeping importer (from Alipay/WeChat/Huobi etc. to Beancount/Ledger).";
> +    homepage = "https://github.com/deb-sig/double-entry-generator";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ rennsax ];

```suggestion
    maintainers = with maintainers; [ rennsax ];
    mainProgram = "double-entry-generator";
```
