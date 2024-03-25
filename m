From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Mon, 25 Mar 2024 21:06:49 +0000
Message-ID: <296454.rc1538240749@nixpkgs.nixlore.dev>
In-Reply-To: <296454@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#discussion_r1538240749
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1144,6 +1144,7 @@ mapAliases ({
>    teleprompter = throw "teleprompter has been removed. reason: upstream dead and does not work with recent electron versions"; # Adedd 2024-03-14
>    tensile = throw "'tensile' has been replaced with 'rocmPackages.tensile'"; # Added 2023-10-08
>    testVersion = testers.testVersion; # Added 2022-04-20
> +  tetrio-desktop = TETR.IO; # Added 2024-03-25

This won't work because there is no "TETR.IO" package, it is still called `tetrio-desktop`.
Also I think the package naming convention is to have it all lowercase, so `tetr.io`. 

Personally I don't really see a reason why we should rename the package though :thinking:
