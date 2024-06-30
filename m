From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 08:10:51 +0000
Message-ID: <272380.rc1660098150@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.62d13413f428@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.62d13413f428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660098150
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mitm-cache/default.nix b/pkgs/build-support/mitm-cache/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "mitm-cache";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "chayleaf";
> +    repo = "mitm-cache";
> +    rev = "1bde02a3a0ab3ff7db98d5cbc85182c86cdd886f";

```suggestion
    rev = "v${version}";
```
