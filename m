From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiki-tui: fix compilation with rust 1.80
Date: Wed, 14 Aug 2024 09:04:24 +0000
Message-ID: <334569.rc1716567645@nixpkgs.nixlore.dev>
In-Reply-To: <334569.patch.47f2f9f22dc9@nixpkgs.nixlore.dev>
References: <334569@nixpkgs.nixlore.dev> <334569.patch.47f2f9f22dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334569#discussion_r1716567645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wiki-tui/default.nix b/pkgs/misc/wiki-tui/default.nix
> @@ -19,25 +20,29 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-euyg4wYWYerYT3hKdOCjokx8lJldGN7E3PHimDgQy3U=";
>    };

Normally patches and cargoPatches would be placed close to src.
