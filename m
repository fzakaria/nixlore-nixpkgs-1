From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leftwm-theme: init at 0.1.2, leftwm-config: init at a9f2f21ece3a01d6c36610295ae3163644d3f99e
Date: Thu, 06 Jun 2024 17:42:37 +0000
Message-ID: <317279.rc1629973521@nixpkgs.nixlore.dev>
In-Reply-To: <317279.rc1629814864@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev> <317279.rc1629814864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279#discussion_r1629973521
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "leftwm-theme";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "leftwm";
> +    repo = pname;

~~Indeed unnecessary usage of variables, thanks for the suggestion!~~ Wait I confused myself! pname is defined either way! Is there a convention/expectation of having repo not use a variable/pname? Or is it a personal preference thing?
