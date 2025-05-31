From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sat, 31 May 2025 21:06:18 +0000
Message-ID: <412746.rc2118252126@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.70019aea0625@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.70019aea0625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118252126
X-GitHub-Login: roberth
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

```suggestion
    Create an attribute set of packages built for the specified apache-httpd package.
```
