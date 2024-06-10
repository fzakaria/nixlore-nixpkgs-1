From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batmon: init at 0.0.1
Date: Mon, 10 Jun 2024 20:38:24 +0000
Message-ID: <318868.rc1633801748@nixpkgs.nixlore.dev>
In-Reply-To: <318868.patch.b8e73f70085d@nixpkgs.nixlore.dev>
References: <318868@nixpkgs.nixlore.dev> <318868.patch.b8e73f70085d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318868#discussion_r1633801748
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batmon/package.nix b/pkgs/by-name/ba/batmon/package.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
}:

rustPlatform.buildRustPackage rec {
```
