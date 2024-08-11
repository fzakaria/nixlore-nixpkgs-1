From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-cli: init at 0.1.1
Date: Sun, 11 Aug 2024 13:57:46 +0000
Message-ID: <333198.rc1712992765@nixpkgs.nixlore.dev>
In-Reply-To: <333198.rc1712984911@nixpkgs.nixlore.dev>
References: <333198@nixpkgs.nixlore.dev> <333198.rc1712984911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333198#discussion_r1712992765
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  darwin,
> +}:
> +let
> +  version = "0.1.1";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "forgejo-cli";
> +  inherit version;

> Any particular reason?

Personal preference really. I mean I created this issue out of curiosity what others think https://github.com/NixOS/nixpkgs/issues/315337
