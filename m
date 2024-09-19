From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ntc-templates: 6.0.0 -> 7.5.0
Date: Thu, 19 Sep 2024 04:07:51 +0000
Message-ID: <342956.rc1766118692@nixpkgs.nixlore.dev>
In-Reply-To: <342956.patch.7b40f54d169a@nixpkgs.nixlore.dev>
References: <342956@nixpkgs.nixlore.dev> <342956.patch.7b40f54d169a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342956#discussion_r1766118692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ntc-templates/default.nix b/pkgs/development/python-modules/ntc-templates/default.nix
> @@ -23,7 +23,7 @@ buildPythonPackage rec {
>      owner = "networktocode";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-E8n4ZcCH8xxU5XXVxQUl8844RnRpnbHy/LnjHlz7Eeg=";
> +    hash = "sha256-hziTGQTMoeQP/W1JdXOZ95P2gzIFYsBM8tvZ+kqvbBo=";
>    };
>  
>    nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
