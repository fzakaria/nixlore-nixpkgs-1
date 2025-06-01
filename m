From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sun, 01 Jun 2025 08:33:23 +0000
Message-ID: <412746.rc2118881513@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2118252969@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2118252969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118881513
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10236,6 +10236,21 @@ with pkgs;
>    apacheHttpd_2_4 = callPackage ../servers/http/apache-httpd/2.4.nix { };
>    apacheHttpd = apacheHttpd_2_4;
>  
> +  /**
> +    Create an attributeset of packages built for the specified apache-httpd package.
> +    Mostly contains apache-httpd modules (auth_mellon, ca, crl, ...).

Fixed.
