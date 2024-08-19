From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Mon, 19 Aug 2024 08:24:33 +0000
Message-ID: <332719.rc1721398239@nixpkgs.nixlore.dev>
In-Reply-To: <332719.rc1721287735@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev> <332719.rc1721287735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#discussion_r1721398239
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "userborn";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nikstur";

I agree. Always happy to accept contributions (incl. eventually moving the repo to another org)!
