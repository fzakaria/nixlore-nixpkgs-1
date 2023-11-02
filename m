From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zcbor: init at 0.7.0
Date: Thu, 02 Nov 2023 03:00:09 +0000
Message-ID: <264438.rc1379536970@nixpkgs.nixlore.dev>
In-Reply-To: <264438.patch.1646eec3be16@nixpkgs.nixlore.dev>
References: <264438@nixpkgs.nixlore.dev> <264438.patch.1646eec3be16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264438#discussion_r1379536970
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zcbor/default.nix b/pkgs/development/python-modules/zcbor/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pyyaml
> +    regex
> +  ];
> +
> +  pythonImportsCheck = [ "zcbor" ];
> +
> +  meta = with lib; {
> +    description = "A low footprint CBOR library in the C language (C++ compatible), tailored for use in microcontrollers.";

```suggestion
    description = "A low footprint CBOR library in the C language (C++ compatible), tailored for use in microcontrollers";
```
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
