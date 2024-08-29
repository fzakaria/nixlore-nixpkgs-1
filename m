From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Thu, 29 Aug 2024 08:05:54 +0000
Message-ID: <337542.rc1735760856@nixpkgs.nixlore.dev>
In-Reply-To: <337542.patch.99ebda423fc8@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.patch.99ebda423fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1735760856
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prettytable/default.nix b/pkgs/development/python-modules/prettytable/default.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>      owner = "jazzband";
>      repo = "prettytable";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-S23nUCA2WTxnCKKKFrtN9HYjP0SHUBPPsVNAc4SYlVg=";
> +    hash = "sha256-AxbrGJmNOvDXQaTS2PnefNtJVPo/QdXm1Pf94PG9Jdw=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
