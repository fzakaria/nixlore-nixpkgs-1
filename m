From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ev: init at unstable-2023-10-31
Date: Tue, 19 Dec 2023 17:04:13 +0000
Message-ID: <274505.rc1431705564@nixpkgs.nixlore.dev>
In-Reply-To: <274505.patch.9f1bfb2ad78b@nixpkgs.nixlore.dev>
References: <274505@nixpkgs.nixlore.dev> <274505.patch.9f1bfb2ad78b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274505#discussion_r1431705564
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-ev/default.nix b/pkgs/development/hare-third-party/hare-ev/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv
> +, lib
> +, fetchFromSourcehut
> +, hare
> +, unstableGitUpdater
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
the rec here isn't used so we should remove it.
