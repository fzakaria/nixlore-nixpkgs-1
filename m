From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-autoinherit: init at 0.1.3
Date: Tue, 02 Apr 2024 11:33:55 +0000
Message-ID: <299925.rc1547689343@nixpkgs.nixlore.dev>
In-Reply-To: <299925.rc1547669981@nixpkgs.nixlore.dev>
References: <299925@nixpkgs.nixlore.dev> <299925.rc1547669981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299925#discussion_r1547689343
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-autoinherit/package.nix b/pkgs/by-name/ca/cargo-autoinherit/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-autoinherit";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "mainmatter";
> +    repo = pname;

Why?
