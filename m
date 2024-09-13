From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.can-isotp: init at 2.0.6
Date: Fri, 13 Sep 2024 05:31:50 +0000
Message-ID: <341270.rc1758204356@nixpkgs.nixlore.dev>
In-Reply-To: <341270.r2302148684@nixpkgs.nixlore.dev>
References: <341270@nixpkgs.nixlore.dev> <341270.r2302148684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341270#discussion_r1758204356
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-can-isotp/default.nix b/pkgs/development/python-modules/python-can-isotp/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ] ++ passthru.optional-dependencies.test;
> +
> +  pythonImportsCheck = [ "isotp" ];
> +
> +  meta = with lib; {
> +    description = "A Python package that provides support for ISO-TP (ISO-15765) protocol";

```suggestion
    description = "Python package that provides support for ISO-TP (ISO-15765) protocol";
```
> Not start with definite (“The”) or indefinite (“A”/“An”) article.


https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
