From: "Builditluc" <Builditluc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiki-tui: fix compilation with rust 1.80
Date: Wed, 14 Aug 2024 09:14:58 +0000
Message-ID: <334569.rc1716584608@nixpkgs.nixlore.dev>
In-Reply-To: <334569.rc1716567896@nixpkgs.nixlore.dev>
References: <334569@nixpkgs.nixlore.dev> <334569.rc1716567896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334569#discussion_r1716584608
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wiki-tui/default.nix b/pkgs/misc/wiki-tui/default.nix
> @@ -19,25 +20,29 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-euyg4wYWYerYT3hKdOCjokx8lJldGN7E3PHimDgQy3U=";

Just out of curiosity, why to we no longer do this?
