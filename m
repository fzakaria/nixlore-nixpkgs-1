From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: 6.0.1 -> 6.1.0
Date: Sun, 22 Sep 2024 14:55:04 +0000
Message-ID: <343717.rc1770572577@nixpkgs.nixlore.dev>
In-Reply-To: <343717.rc1770562800@nixpkgs.nixlore.dev>
References: <343717@nixpkgs.nixlore.dev> <343717.rc1770562800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343717#discussion_r1770572577
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
> @@ -102,6 +93,7 @@ stdenv'.mkDerivation rec {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {

Done
