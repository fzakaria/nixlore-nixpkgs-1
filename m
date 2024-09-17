From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moq-relay: init at v0.6.2
Date: Tue, 17 Sep 2024 18:46:03 +0000
Message-ID: <342442.rc1763732238@nixpkgs.nixlore.dev>
In-Reply-To: <342442.r2310579182@nixpkgs.nixlore.dev>
References: <342442@nixpkgs.nixlore.dev> <342442.r2310579182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342442#discussion_r1763732238
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5828,6 +5828,10 @@ with pkgs;
>  
>    mousetweaks = callPackage ../applications/accessibility/mousetweaks { };
>  
> +  moq-relay = callPackage ../by-name/mo/moq-relay/package.nix {
> +    inherit libressl pkg-config;
> +  };
> +

IIRC, this isn't required for packages in ``by-name``.
Feel free to correct me if I'm wrong tho :P
