From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.asn1tools: disable failing tests
Date: Tue, 16 Jan 2024 13:26:09 +0000
Message-ID: <281313.rc1453425731@nixpkgs.nixlore.dev>
In-Reply-To: <281313.rc1453355843@nixpkgs.nixlore.dev>
References: <281313@nixpkgs.nixlore.dev> <281313.rc1453355843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281313#discussion_r1453425731
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asn1tools/default.nix b/pkgs/development/python-modules/asn1tools/default.nix
> @@ -42,14 +46,19 @@ buildPythonPackage rec {
> [...]
>  
> -
>    pythonImportsCheck = [
>      "asn1tools"
>    ];
>  
> +  disabledTests = [
> +    # https://github.com/eerimoq/asn1tools/issues/167

Thanks, added.
