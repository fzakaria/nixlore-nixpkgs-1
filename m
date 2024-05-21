From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coconutbattery: 3.9.14 -> 3.9.17
Date: Tue, 21 May 2024 15:50:30 +0000
Message-ID: <296708.rc1608563921@nixpkgs.nixlore.dev>
In-Reply-To: <296708.patch.be58312bc600@nixpkgs.nixlore.dev>
References: <296708@nixpkgs.nixlore.dev> <296708.patch.be58312bc600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296708#discussion_r1608563921
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coconutbattery/package.nix b/pkgs/by-name/co/coconutbattery/package.nix
> @@ -5,11 +5,15 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "coconutbattery";
> -  version = "3.9.14";
> +  version = "3.9.16,278173DA";

please split of the rev into a separate variable, as the current schema will not work well on https://repology.org/project/coconutbattery/versions
