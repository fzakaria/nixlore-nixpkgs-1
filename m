From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Thu, 23 Nov 2023 14:27:41 +0000
Message-ID: <266868.rc1403456853@nixpkgs.nixlore.dev>
In-Reply-To: <266868.patch.d6d57061972a@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev> <266868.patch.d6d57061972a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#discussion_r1403456853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qt/default.nix b/pkgs/development/libraries/accounts-qt/default.nix
> @@ -11,8 +11,29 @@ mkDerivation rec {
>      owner = "accounts-sso";

Can we shuffle that into normal ordering?
