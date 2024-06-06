From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entropy: init at 1.0.7
Date: Thu, 06 Jun 2024 03:47:06 +0000
Message-ID: <317517.rc1628738376@nixpkgs.nixlore.dev>
In-Reply-To: <317517.patch.742c4b07746a@nixpkgs.nixlore.dev>
References: <317517@nixpkgs.nixlore.dev> <317517.patch.742c4b07746a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317517#discussion_r1628738376
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entropy/package.nix b/pkgs/by-name/en/entropy/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-GFFBZMwGV+dnf05lWtUVFIeq7QXc3ylQn27OXBv9ND0=";
> +  };
> +
> +  vendorHash = "sha256-rELkSYwqfMFX++w6e7/7suzPaB91GhbqFsLaYCeeIm4=";
> +
> +  meta = {
> +    description = "Entropy is a CLI tool that will scan your codebase for high entropy lines, which are often secrets.";

https://github.com/NixOS/nixpkgs/tree/master/pkgs/#meta-attributes
```suggestion
    description = "Tool to scan your codebase for high entropy lines, which are often secrets";
```
