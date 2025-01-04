From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Sat, 04 Jan 2025 21:43:46 +0000
Message-ID: <370942.rc1903157240@nixpkgs.nixlore.dev>
In-Reply-To: <370942.patch.257eef70a245@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev> <370942.patch.257eef70a245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#discussion_r1903157240
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-thumb/package.nix b/pkgs/by-name/st/stl-thumb/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +pkgs.rustPlatform.buildRustPackage rec {
> +  pname = "stl-thumb";
> +  version = "0.5.0-6bc9057";
> +
> +  src = fetchFromGitHub {
> +    owner = "unlimitedbacon";
> +    repo = pname;
> +    rev = "6bc90573b2cddda3f8916b2716898298475406c0";

```suggestion
    tag = "v${version}";
```
