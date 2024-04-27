From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Sat, 27 Apr 2024 15:29:47 +0000
Message-ID: <303669.rc1581847396@nixpkgs.nixlore.dev>
In-Reply-To: <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1581847396
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,13 +1,72 @@
> [...]
> +      pythonImportsCheck = [
> +        "rtf_tokenize"
> +      ];
> +    };
> +  in mkDerivationWith buildPythonPackage rec {
>      pname = "plover";
> -    version = "4.0.0.dev10";
> +    version = "4.0.0.dev12";

dev12 is from 2022-08-08, any reason for not using the latest pre-release? The 4.0.0rc2+6.g53c416f release is using a tag "continuous" which sounds like it might be deleted/renamed, so maybe not that one, but v4.0.0rc2 should work
