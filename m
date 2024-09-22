From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: 6.0.1 -> 6.1.0
Date: Sun, 22 Sep 2024 14:06:41 +0000
Message-ID: <343717.rc1770562800@nixpkgs.nixlore.dev>
In-Reply-To: <343717.patch.bf82581fda88@nixpkgs.nixlore.dev>
References: <343717@nixpkgs.nixlore.dev> <343717.patch.bf82581fda88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343717#discussion_r1770562800
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
> @@ -102,6 +93,7 @@ stdenv'.mkDerivation rec {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {

Could you use `lib.licenses`, `lib.maintainers`, and `lib.platforms` to remove `with lib;`? (ref: https://github.com/NixOS/nixpkgs/issues/208242)
