From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sequoia-sq: 1.1.0 -> 1.2.0
Date: Sun, 23 Mar 2025 15:55:47 +0000
Message-ID: <380960.rc2009151740@nixpkgs.nixlore.dev>
In-Reply-To: <380960.patch.a95cb00e1a64@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev> <380960.patch.a95cb00e1a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960#discussion_r2009151740
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -74,10 +70,10 @@ rustPlatform.buildRustPackage rec {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    description = "Cool new OpenPGP implementation";
> +    description = "A command line application exposing a useful set of OpenPGP functionality for common tasks.";

Perhaps it should be.

```suggestion
    description = "Command line application exposing a useful set of OpenPGP functionality for common tasks";
```

Because of https://github.com/NixOS/nixpkgs/blob/9829e28e9b7b5788e34f157d9024840f38888e87/pkgs/README.md#L408-L411
