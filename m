From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dim: init at 0-unstable-2023-12-29
Date: Fri, 16 Feb 2024 16:50:25 +0000
Message-ID: <289318.rc1492738542@nixpkgs.nixlore.dev>
In-Reply-To: <289318.patch.10bb09d36cdb@nixpkgs.nixlore.dev>
References: <289318@nixpkgs.nixlore.dev> <289318.patch.10bb09d36cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289318#discussion_r1492738542
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dim/package.nix b/pkgs/by-name/di/dim/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  libva,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "dim";
> +  version = "unstable-2023-12-29";
> +  src = fetchFromGitHub {
> +    owner = "Dusk-Labs";
> +    repo = pname;

```suggestion
    repo = "dim";
```

https://github.com/NixOS/nixpkgs/issues/277994
