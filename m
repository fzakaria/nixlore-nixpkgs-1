From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpspeeder: init at 20230206.0
Date: Tue, 04 Mar 2025 14:06:04 +0000
Message-ID: <385260.rc1979525910@nixpkgs.nixlore.dev>
In-Reply-To: <385260.patch.b7fb205edeab@nixpkgs.nixlore.dev>
References: <385260@nixpkgs.nixlore.dev> <385260.patch.b7fb205edeab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385260#discussion_r1979525910
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udpspeeder/package.nix b/pkgs/by-name/ud/udpspeeder/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,

```suggestion
  cmake,
  versionCheckHook,
  nix-update-script,
```
