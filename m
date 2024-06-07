From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leftwm-theme: init at 0.1.2, leftwm-config: init at 0-unstable-2024-03-23
Date: Fri, 07 Jun 2024 17:00:22 +0000
Message-ID: <317805.rc1631478163@nixpkgs.nixlore.dev>
In-Reply-To: <317805.rc1630705789@nixpkgs.nixlore.dev>
References: <317805@nixpkgs.nixlore.dev> <317805.rc1630705789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317805#discussion_r1631478163
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "leftwm-theme";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "leftwm";
> +    repo = "leftwm-theme";
> +    rev = "refs/tags/${version}";

Aand also on it!
