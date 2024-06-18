From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-tools: init at 2.9
Date: Tue, 18 Jun 2024 15:19:45 +0000
Message-ID: <320704.rc1644647903@nixpkgs.nixlore.dev>
In-Reply-To: <320704.patch.a7e4a56f0a53@nixpkgs.nixlore.dev>
References: <320704@nixpkgs.nixlore.dev> <320704.patch.a7e4a56f0a53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320704#discussion_r1644647903
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sof-tools/package.nix b/pkgs/by-name/so/sof-tools/package.nix
> @@ -0,0 +1,26 @@
> +{ pkgs, lib, cmake, alsa-lib }:
> +
> +pkgs.stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
