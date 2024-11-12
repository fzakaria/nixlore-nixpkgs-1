From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] termscp: 1.15.0 -> 1.16.1
Date: Tue, 12 Nov 2024 15:51:12 +0000
Message-ID: <355461.rc1838345588@nixpkgs.nixlore.dev>
In-Reply-To: <355461.patch.739577bcf30a@nixpkgs.nixlore.dev>
References: <355461@nixpkgs.nixlore.dev> <355461.patch.739577bcf30a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355461#discussion_r1838345588
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
> @@ -1,61 +1,69 @@
> [...]
> +  version = "0.16.1";
>  
>    src = fetchFromGitHub {
>      owner = "veeso";
>      repo = "termscp";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-/WYhwt/GAULX/UY1GyqzauaMRlVuvAwwS0DNfYB7aD4=";
> +    rev = "f2efb25ad7c4de35d10a64130e9ac54b1187ff4b";

A commit message with 1.16.1 was pushed (https://github.com/veeso/termscp/commit/f2efb25ad7c4de35d10a64130e9ac54b1187ff4b) but there was no git tag created for it
