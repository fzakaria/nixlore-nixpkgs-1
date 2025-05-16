From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Fri, 16 May 2025 19:47:57 +0000
Message-ID: <391574.rc2093596698@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2093596698
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -26,8 +26,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "Aetf";
>      repo = "kmscon";
> -    rev = "a81941f4464e6f9cee75bfb8a1db88c253ede33d";
> -    sha256 = "sha256-l7Prt7CsYi4VCnp9xktvqqNT+4djSdO2GvP1JdxhNSI=";
> +    rev = "f4d9b6bbe3e176bbaf908bf25f40335283227f99";

The version should also be updated:
```diff
-  version = "9.0.0-unstable-2025-01-09";
+  version = "9.0.0-unstable-2025-05-16";
```
