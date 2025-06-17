From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Tue, 17 Jun 2025 21:38:09 +0000
Message-ID: <412746.rc2153214374@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.70019aea0625@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.70019aea0625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2153214374
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10236,6 +10236,21 @@ with pkgs;
>    apacheHttpd_2_4 = callPackage ../servers/http/apache-httpd/2.4.nix { };
>    apacheHttpd = apacheHttpd_2_4;
>  
> +  /**
> +    Create an attribute set of packages built for the specified apache-httpd package.
> +    It contains apache-httpd modules such as `auth_mellon`, `ca`, and `crl`.
> +
> +    # Parameters (positional)

I think we use 'inputs' by convention. Is there a special reason to use a different term?
