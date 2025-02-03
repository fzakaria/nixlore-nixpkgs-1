From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.5.1 -> 2.6.0
Date: Mon, 03 Feb 2025 07:40:42 +0000
Message-ID: <377605.rc1938914613@nixpkgs.nixlore.dev>
In-Reply-To: <377605.patch.21283998ed2f@nixpkgs.nixlore.dev>
References: <377605@nixpkgs.nixlore.dev> <377605.patch.21283998ed2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377605#discussion_r1938914613
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
> @@ -144,7 +144,7 @@ stdenv.mkDerivation rec {
>      owner = "VCVRack";
>      repo = "Rack";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
