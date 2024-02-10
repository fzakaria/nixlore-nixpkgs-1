From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.levenshtein: 0.23.0 -> 0.24.0
Date: Sat, 10 Feb 2024 14:07:35 +0000
Message-ID: <285216.rc1485124796@nixpkgs.nixlore.dev>
In-Reply-To: <285216.rc1477475490@nixpkgs.nixlore.dev>
References: <285216@nixpkgs.nixlore.dev> <285216.rc1477475490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285216#discussion_r1485124796
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-docx/default.nix b/pkgs/development/python-modules/python-docx/default.nix
> @@ -47,6 +47,16 @@ buildPythonPackage rec {
>      "docx"
>    ];
>  
> +  disabledTests = [
> +    # lxml.etree.XMLSyntaxError: Blank needed here, line 1, column 21

Thanks for the link.
