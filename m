From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsboat: 2.38 -> 2.39
Date: Mon, 24 Mar 2025 14:21:37 +0000
Message-ID: <392714.rc2010283642@nixpkgs.nixlore.dev>
In-Reply-To: <392714.rc2010269087@nixpkgs.nixlore.dev>
References: <392714@nixpkgs.nixlore.dev> <392714.rc2010269087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392714#discussion_r2010283642
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsboat/package.nix b/pkgs/by-name/ne/newsboat/package.nix
> @@ -20,17 +20,17 @@
>  
>  rustPlatform.buildRustPackage rec {

Nice! Thanks for bringing this up, @toastal, I've made the appropriate changes to this PR.
