From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: add meta.changelog, modernize
Date: Mon, 21 Apr 2025 20:44:07 +0000
Message-ID: <400623.rc2052975260@nixpkgs.nixlore.dev>
In-Reply-To: <400623.patch.8a753704ff13@nixpkgs.nixlore.dev>
References: <400623@nixpkgs.nixlore.dev> <400623.patch.8a753704ff13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400623#discussion_r2052975260
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
> @@ -50,9 +50,10 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {

could remove this
