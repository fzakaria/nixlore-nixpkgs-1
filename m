From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qmmp: 2.1.8 -> 2.2.5, move to by-name
Date: Sun, 20 Apr 2025 17:14:36 +0000
Message-ID: <397854.rc2051770695@nixpkgs.nixlore.dev>
In-Reply-To: <397854.patch.29cbd49b11bb@nixpkgs.nixlore.dev>
References: <397854@nixpkgs.nixlore.dev> <397854.patch.29cbd49b11bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397854#discussion_r2051770695
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmmp/package.nix b/pkgs/by-name/qm/qmmp/package.nix
> @@ -57,24 +55,24 @@
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
