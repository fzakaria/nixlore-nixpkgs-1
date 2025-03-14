From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamcontroller: 1.5.0-beta.7 -> 1.5.0-beta.8
Date: Fri, 14 Mar 2025 11:31:01 +0000
Message-ID: <389259.rc1995386164@nixpkgs.nixlore.dev>
In-Reply-To: <389259.rc1992906986@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev> <389259.rc1992906986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259#discussion_r1995386164
X-GitHub-Login: ulrikstrid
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

There is a module, should we move things like this there instead? And how do I know if the user is running KDE? Do I just look for `services.desktopManager.plasma6.enable = true;` ?
