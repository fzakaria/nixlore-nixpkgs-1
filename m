From: "bmanuel" <bmanuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: add support for darwin platforms
Date: Thu, 18 Jan 2024 23:28:31 +0000
Message-ID: <281437.rc1458081433@nixpkgs.nixlore.dev>
In-Reply-To: <281437.rc1458078429@nixpkgs.nixlore.dev>
References: <281437@nixpkgs.nixlore.dev> <281437.rc1458078429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281437#discussion_r1458081433
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -28,7 +37,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/jtroo/kanata";
>      license = licenses.lgpl3Only;
>      maintainers = with maintainers; [ linj ];

I am definitely up for helping. Is it best to do that in a separate PR or as part of this one?
