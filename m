From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Wed, 03 Jun 2026 00:14:01 +0000
Message-ID: <398998.rc3345183038@nixpkgs.nixlore.dev>
In-Reply-To: <398998.rc2207569541@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev> <398998.rc2207569541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#discussion_r3345183038
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-tauri/package.nix b/pkgs/by-name/de/deltachat-tauri/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit pname version src;
> +    hash = "sha256-WUk6PoTSHDL/9wZVwDLksfuIBs8hTxjG4aeAMDUaB8o=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-PntpKkF5Z7lXd3zIbuIdI2m9iNmQkFqidTKuOUJT6zs=";

it is fixed meanwhile
