From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just-lsp: init at 0.2.0
Date: Sun, 20 Apr 2025 02:06:46 +0000
Message-ID: <400009.rc2051616428@nixpkgs.nixlore.dev>
In-Reply-To: <400009.patch.6bb2e73ec98f@nixpkgs.nixlore.dev>
References: <400009@nixpkgs.nixlore.dev> <400009.patch.6bb2e73ec98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400009#discussion_r2051616428
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just-lsp/package.nix b/pkgs/by-name/ju/just-lsp/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "just-lsp";
> +  version = "0.2.0";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-k8wb2A5f9LaE2mt/E+XugaWYuR9xFsWBhPw9guuYjbU=";
> +  };

fetchFromGitHub is preferred
