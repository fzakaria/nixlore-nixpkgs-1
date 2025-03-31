From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: Migrate to by-name.
Date: Mon, 31 Mar 2025 16:42:12 +0000
Message-ID: <394942.rc2021383436@nixpkgs.nixlore.dev>
In-Reply-To: <394942.patch.1ebd0f5a5c39@nixpkgs.nixlore.dev>
References: <394942@nixpkgs.nixlore.dev> <394942.patch.1ebd0f5a5c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394942#discussion_r2021383436
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fluidsynth";
> +  version = "2.4.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "FluidSynth";
> +    repo = "fluidsynth";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
