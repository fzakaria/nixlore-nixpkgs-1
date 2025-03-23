From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdbctl: init at 1.0.0
Date: Sun, 23 Mar 2025 10:01:27 +0000
Message-ID: <392023.rc2009065947@nixpkgs.nixlore.dev>
In-Reply-To: <392023.rc2008989562@nixpkgs.nixlore.dev>
References: <392023@nixpkgs.nixlore.dev> <392023.rc2008989562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392023#discussion_r2009065947
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asdbctl/package.nix b/pkgs/by-name/as/asdbctl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "asdbctl";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "juliuszint";
> +    repo = "asdbctl";
> +    rev = "v${finalAttrs.version}";

Fixed.
