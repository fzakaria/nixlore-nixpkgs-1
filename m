From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigi: 3.6.1 -> 3.6.3
Date: Thu, 08 Feb 2024 23:26:16 +0000
Message-ID: <287165.rc1483701979@nixpkgs.nixlore.dev>
In-Reply-To: <287165.rc1482702269@nixpkgs.nixlore.dev>
References: <287165@nixpkgs.nixlore.dev> <287165.rc1482702269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287165#discussion_r1483701979
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sigi/default.nix b/pkgs/applications/misc/sigi/default.nix
> @@ -2,14 +2,14 @@
> [...]
>    src = fetchCrate {
>      inherit pname version;
> -    sha256 = "sha256-UL4V/5XvqaqO4R2ievw379D/rzHf/ITgvG3BcSbMeTQ=";
> +    sha256 = "sha256-JGQ9UbkS3Q1ohy6vtiUlPijuffH4Gb99cZCKreGqE/U=";
>    };
>  
> -  cargoSha256 = "sha256-wzTUK4AvJmBK7LX7CLCAeAXLDxMJA/3qs/KT1+pMaoI=";
> +  cargoSha256 = "sha256-W/ekk4tsYxG7FXzJW5i0Ii7nLgDHCSCjO3couN+/sMk=";

I'm not quite sure I understand the benefits or preference from the docs... but I'm all for trying it out. Updated with this
