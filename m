From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zcbor: init at 0.7.0
Date: Thu, 02 Nov 2023 14:52:57 +0000
Message-ID: <264438.rc1380274876@nixpkgs.nixlore.dev>
In-Reply-To: <264438.rc1379536970@nixpkgs.nixlore.dev>
References: <264438@nixpkgs.nixlore.dev> <264438.rc1379536970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264438#discussion_r1380274876
X-GitHub-Login: otavio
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

Fixed. Thanks.
