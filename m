From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/ghcup: init at v0.1.50.1
Date: Thu, 24 Apr 2025 15:48:37 +0000
Message-ID: <385862.rc2058761946@nixpkgs.nixlore.dev>
In-Reply-To: <385862.patch.879aec8835b6@nixpkgs.nixlore.dev>
References: <385862@nixpkgs.nixlore.dev> <385862.patch.879aec8835b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385862#discussion_r2058761946
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/ghcup/default.nix b/pkgs/development/tools/haskell/ghcup/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ghcup";
> +  version = "0.1.40.0";
> +
> +  src = fetchurl {
> +    url = "https://downloads.haskell.org/~ghcup/${version}/x86_64-linux-ghcup-${version}";
> +    sha256 = "sha256-cMpStz7nlvXEO0JZ9/ztwqDWDYWmqe1AqC6oVT/KNKA=";

```suggestion
    hash = "sha256-cMpStz7nlvXEO0JZ9/ztwqDWDYWmqe1AqC6oVT/KNKA=";
```
