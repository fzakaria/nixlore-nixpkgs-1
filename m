From: "WoutSwinkels" <WoutSwinkels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpi: init at 1.0.6
Date: Thu, 24 Oct 2024 09:36:47 +0000
Message-ID: <349522.rc1814640915@nixpkgs.nixlore.dev>
In-Reply-To: <349522.rc1811947776@nixpkgs.nixlore.dev>
References: <349522@nixpkgs.nixlore.dev> <349522.rc1811947776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349522#discussion_r1814640915
X-GitHub-Login: WoutSwinkels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpi/package.nix b/pkgs/by-name/tp/tpi/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "tpi";
> +  version = "1.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "turing-machines";
> +    repo = "tpi";
> +    rev = "v1.0.6";

Okay, I will do that and add my email address
