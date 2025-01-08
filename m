From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: add update script; 0.30.0 -> 0.31.2
Date: Wed, 08 Jan 2025 07:26:31 +0000
Message-ID: <370167.rc1906590812@nixpkgs.nixlore.dev>
In-Reply-To: <370167.rc1906556386@nixpkgs.nixlore.dev>
References: <370167@nixpkgs.nixlore.dev> <370167.rc1906556386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370167#discussion_r1906590812
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splitcode/package.nix b/pkgs/by-name/sp/splitcode/package.nix
> @@ -17,11 +18,9 @@ stdenv.mkDerivation {
>      owner = "pachterlab";
>      repo = "splitcode";
>      rev = "v${version}";

With `rev`, some mismatch can happen if both a branch and a tag are named the same.
`tag` is more robust in this regard and is now encouraged over `rev` (when possible).
