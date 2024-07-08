From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlykey-agent: Add missing cython dependency
Date: Mon, 08 Jul 2024 01:12:31 +0000
Message-ID: <325182.rc1667832400@nixpkgs.nixlore.dev>
In-Reply-To: <325182.rc1667634792@nixpkgs.nixlore.dev>
References: <325182@nixpkgs.nixlore.dev> <325182.rc1667634792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325182#discussion_r1667832400
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
> @@ -52,7 +52,7 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "sha256-SbGb7CjcD7cFPvASZtip56B4uxRiFKZBvbsf6sb8fds=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli setuptools ];
> +  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli setuptools cython ];

Thanks for the details.
Sorry I didn't look at the error log carefully, but I think your approach is reasonable.
