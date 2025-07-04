From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitile: init at 0.4.0
Date: Fri, 04 Jul 2025 02:21:03 +0000
Message-ID: <391979.rc2184148905@nixpkgs.nixlore.dev>
In-Reply-To: <391979.patch.14f8dfc87833@nixpkgs.nixlore.dev>
References: <391979@nixpkgs.nixlore.dev> <391979.patch.14f8dfc87833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391979#discussion_r2184148905
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitile/package.nix b/pkgs/by-name/gi/gitile/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  guile-git,
> +  guile-gnutls,
> +  guile-syntax-highlight,
> +  pkg-config,
> +}:
> +stdenv.mkDerivation {
> +  pname = "gitile";
> +  version = "unstable-2022-02-21";

[Version must start with a digit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
