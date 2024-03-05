From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.docformatter: fix disable failing tests
Date: Tue, 05 Mar 2024 21:07:35 +0000
Message-ID: <293284.rc1513502886@nixpkgs.nixlore.dev>
In-Reply-To: <293284.patch.3bec5c694104@nixpkgs.nixlore.dev>
References: <293284@nixpkgs.nixlore.dev> <293284.patch.3bec5c694104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293284#discussion_r1513502886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docformatter/default.nix b/pkgs/development/python-modules/docformatter/default.nix
> @@ -51,6 +51,12 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # Added until the tests are fixed upstream

The comment would be more useful when it contained why the tests fail in the first place
