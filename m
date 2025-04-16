From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 12.0.0 -> 12.0.1
Date: Wed, 16 Apr 2025 09:44:59 +0000
Message-ID: <399135.rc2046541670@nixpkgs.nixlore.dev>
In-Reply-To: <399135.patch.53064fdbca14@nixpkgs.nixlore.dev>
References: <399135@nixpkgs.nixlore.dev> <399135.patch.53064fdbca14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399135#discussion_r2046541670
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvdb/default.nix b/pkgs/development/libraries/openvdb/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>      owner = "AcademySoftwareFoundation";
>      repo = "openvdb";
>      rev = "v${version}";
> -    sha256 = "sha256-S2uvzDCrTxAmvUMJr5PChcYTqhIHvRZbOfQLtUvzypI=";
> +    sha256 = "sha256-ofVhwULBDzjA+bfhkW12tgTMnFB/Mku2P2jDm74rutY=";

optional: 
```suggestion
    hash = "sha256-ofVhwULBDzjA+bfhkW12tgTMnFB/Mku2P2jDm74rutY=";
```
