From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfreeze: init at 0-unstable-2024-05-23
Date: Fri, 24 May 2024 01:28:30 +0000
Message-ID: <314114.rc1612558566@nixpkgs.nixlore.dev>
In-Reply-To: <314114.patch.b49599be7220@nixpkgs.nixlore.dev>
References: <314114@nixpkgs.nixlore.dev> <314114.patch.b49599be7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314114#discussion_r1612558566
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  libxkbcommon
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage {
```

Unused when you remove the `repo = pname;` as suggested below.
