From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tidalapi: 0.8.3 -> 0.8.4
Date: Sat, 12 Jul 2025 07:47:49 +0000
Message-ID: <424524.rc2202419946@nixpkgs.nixlore.dev>
In-Reply-To: <424524.rc2202418496@nixpkgs.nixlore.dev>
References: <424524@nixpkgs.nixlore.dev> <424524.rc2202418496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424524#discussion_r2202419946
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
> @@ -12,15 +12,19 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-3I5Xi9vmyAlUNKBmmTuGnetaiiVzL3sEEy31npRZlFU=";
> +  src = fetchFromGitHub {
> +    owner = "EbbLabs";
> +    repo = "python-tidal";
> +    tag = "v${version}";
> +    hash = "sha256-PSM4aLjvG8b2HG86SCLgPjPo8PECVD5XrNZSbiAxcSk=";

~~fetchFromGitHub allows for testing since fetchPypi strips tests~~ My bad, tests are disabled but I just prefer fetchFromGitHub

Better clarified here: #405714
