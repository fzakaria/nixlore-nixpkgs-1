From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amber-secret: add changelog to meta
Date: Mon, 06 Jan 2025 15:11:24 +0000
Message-ID: <371251.rc1904272483@nixpkgs.nixlore.dev>
In-Reply-To: <371251.rc1903419987@nixpkgs.nixlore.dev>
References: <371251@nixpkgs.nixlore.dev> <371251.rc1903419987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371251#discussion_r1904272483
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/amber/default.nix b/pkgs/tools/security/amber/default.nix
> @@ -25,6 +25,7 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {

> passthru.updateScript, nix-update-script

Can we stop adding these everywhere? I'm pretty sure the bot can handle most common cases even without an explicitly set updateScript.
