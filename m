From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fabric-ai: 1.4.122 -> 1.4.167
Date: Fri, 11 Apr 2025 08:18:24 +0000
Message-ID: <395430.rc2039046579@nixpkgs.nixlore.dev>
In-Reply-To: <395430.rc2039041527@nixpkgs.nixlore.dev>
References: <395430@nixpkgs.nixlore.dev> <395430.rc2039041527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395430#discussion_r2039046579
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fabric-ai/package.nix b/pkgs/by-name/fa/fabric-ai/package.nix
> @@ -7,16 +7,18 @@
> [...]
>      repo = "fabric";
>      rev = "v${version}";
> -    hash = "sha256-wFVb2IdYB1T7wozQcjxLE7uVRsIFkPL5rS/8V0LnRcg=";
> +    hash = "sha256-M6YL111YQahrFLaZt+b3EooziCTDpZnO5hGBj1XBVxY=";
>    };
>  
> -  vendorHash = "sha256-eV+Wb3IL8veO7NF5Y5zLgTW9eHJF6ke/0SrDojHF3X8=";
> +  doCheck = false;

I think it worth adding the justification in the Nix file for the next maintainer (to fasten the next review process). This way, we don't rely on Github for getting the information, just on the `nixpkgs` source.
