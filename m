From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmm: 8.2.0 -> 8.3.0
Date: Tue, 17 Jun 2025 10:17:08 +0000
Message-ID: <417464.rc2151893823@nixpkgs.nixlore.dev>
In-Reply-To: <417464.patch.8615db5da2c2@nixpkgs.nixlore.dev>
References: <417464@nixpkgs.nixlore.dev> <417464.patch.8615db5da2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417464#discussion_r2151893823
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmm/package.nix b/pkgs/by-name/op/openmm/package.nix
> @@ -20,13 +20,13 @@
>  
>  stdenv.mkDerivation rec {

Meanwhile, you can use a lambda here (not applicable for Python yet)
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
