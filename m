From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Doc: {pkgs.writers.*} migrate doc-comments
Date: Sat, 14 Sep 2024 17:14:34 +0000
Message-ID: <341880.rc1759768947@nixpkgs.nixlore.dev>
In-Reply-To: <341880.patch.e78c3b6d6e96@nixpkgs.nixlore.dev>
References: <341880@nixpkgs.nixlore.dev> <341880.patch.e78c3b6d6e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341880#discussion_r1759768947
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -426,36 +488,53 @@ rec {
> [...]
> +    Can be called with or without extra arguments.
> +
> +    Example without arguments:
> +      writeFishBin "example" ''
> +        echo hello world
> +      ''
> +
> +    Example with arguments:

Not formated
