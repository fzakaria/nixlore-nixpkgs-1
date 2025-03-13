From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamcontroller: 1.5.0-beta.7 -> 1.5.0-beta.8
Date: Thu, 13 Mar 2025 15:22:30 +0000
Message-ID: <389259.rc1993769191@nixpkgs.nixlore.dev>
In-Reply-To: <389259.rc1992906986@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev> <389259.rc1992906986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259#discussion_r1993769191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -16,18 +16,24 @@
> [...]
>      repo = "StreamController";
>      owner = "StreamController";
>      inherit rev;
> -    hash = "sha256-tgbqURtqp1KbzOfXo4b4Dp3N8Sg8xcUSTwdEFXq+f6w=";
> +    hash = "sha256-pE92/oX9iZYCIhwDkPkjPq/cDUQLUGs+Ou5rjFEIBpo=";
>    };
>  
> +  # Some plugins needs to load things dynamically and in that case we won't find python3 without this

We either need a module or add it to the package for everyone.
