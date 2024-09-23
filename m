From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Mon, 23 Sep 2024 20:51:09 +0000
Message-ID: <343184.rc1772060404@nixpkgs.nixlore.dev>
In-Reply-To: <343184.patch.af4720c14d86@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.patch.af4720c14d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1772060404
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "lsp-ai";
> +  version = "0.7.0";
> +  src = fetchFromGitHub {
> +    owner = "SilasMarvin";
> +    repo = "lsp-ai";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-5chIz9uIKmwnZG1HjEjqZqoWi3aTmh51r5YJD21u2OE=";

```
error: hash mismatch in fixed-output derivation '/nix/store/603ynkpwh0xbdzbl5g2gv6kp3cwxas93-source.drv':
         specified: sha256-5chIz9uIKmwnZG1HjEjqZqoWi3aTmh51r5YJD21u2OE=
            got:    sha256-DwqqZBzLevuRCW6QzGyWdE+JtpW6b3EMDuiWtajv/U4=
error: 1 dependencies of derivation '/nix/store/x7r7r2slg86gj5psr9w1jv300s2lda3y-lsp-ai-0.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qsvfk6d5as6avd0zpmsknyci8w019b7i-review-shell.drv' failed to build
```
