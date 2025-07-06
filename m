From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Sun, 06 Jul 2025 14:19:28 +0000
Message-ID: <422308.rc2188343635@nixpkgs.nixlore.dev>
In-Reply-To: <422308.patch.016a54d519c9@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.patch.016a54d519c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2188343635
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6422,6 +6422,16 @@ with pkgs;
>    phpExtensions = php.extensions;
>    phpPackages = php.packages;
>  
> +  # Import PHP84 interpreter, extensions and packages

```suggestion
  # Import PHP85 interpreter, extensions and packages
```
