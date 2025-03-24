From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsboat: 2.38 -> 2.39
Date: Mon, 24 Mar 2025 14:13:44 +0000
Message-ID: <392714.rc2010269087@nixpkgs.nixlore.dev>
In-Reply-To: <392714.patch.14410b1ed84e@nixpkgs.nixlore.dev>
References: <392714@nixpkgs.nixlore.dev> <392714.patch.14410b1ed84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392714#discussion_r2010269087
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsboat/package.nix b/pkgs/by-name/ne/newsboat/package.nix
> @@ -20,17 +20,17 @@
>  
>  rustPlatform.buildRustPackage rec {

`buildRustPackage` now has the `(finalAttrs:` to avoid `rec`.
