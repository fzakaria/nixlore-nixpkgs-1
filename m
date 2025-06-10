From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Tue, 10 Jun 2025 16:05:49 +0000
Message-ID: <415275.rc2138291280@nixpkgs.nixlore.dev>
In-Reply-To: <415275.patch.29d95e69b7f2@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev> <415275.patch.29d95e69b7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#discussion_r2138291280
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfx/package.nix b/pkgs/by-name/df/dfx/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "dfx";
> +  version = "0.27.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dfinity";
> +    repo = "sdk";
> +    rev = finalAttrs.version;
> +    hash = "sha256-4MEnc5KOvd+TlHq16CZIO04FcDqHO3JlV2T/6pdEg6c=";

Hash seems wrong:
```suggestion
    hash = "sha256-nBc64mgkZiAji8YbV5a8ltPNHMvoGgU/AmgGdCKDuD4=";
```
