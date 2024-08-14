From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: 1.6.1 -> 1.7.0-prerelease-1
Date: Wed, 14 Aug 2024 19:01:44 +0000
Message-ID: <333614.rc1717420887@nixpkgs.nixlore.dev>
In-Reply-To: <333614.rc1716821537@nixpkgs.nixlore.dev>
References: <333614@nixpkgs.nixlore.dev> <333614.rc1716821537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333614#discussion_r1717420887
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -8,19 +8,19 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "kanata";
> -  version = "1.6.1";
> +  version = "1.7.0-prerelease-1";
>  
>    src = fetchFromGitHub {
>      owner = "jtroo";
>      repo = pname;

Hmm, actually I do not think `repo = pname` together with `rec` is an anti-pattern.
