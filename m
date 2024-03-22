From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Fri, 22 Mar 2024 21:32:36 +0000
Message-ID: <298088.rc1536244747@nixpkgs.nixlore.dev>
In-Reply-To: <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev> <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#discussion_r1536244747
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "opcua-commander";
> +  version = "0.37.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "node-opcua";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-WoRbZTgnkWqtHDgguQns7A4pOKLN+m6n4hZ+imv8nWg=";

```
┏━ 1 Errors:
┃ error: hash mismatch in fixed-output derivation '/nix/store/bb4v6nb549v9vnh7z3vzypkd1c31wmvs-source.drv':
┃          specified: sha256-WoRbZTgnkWqtHDgguQns7A4pOKLN+m6n4hZ+imv8nWg=
┃             got:    sha256-wQXSSNinY85Ti+D/zklYP2N8IP3OsN9xQNJuuQr4kVU=
```
