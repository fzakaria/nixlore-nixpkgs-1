From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Mon, 19 Aug 2024 06:48:48 +0000
Message-ID: <332719.rc1721287735@nixpkgs.nixlore.dev>
In-Reply-To: <332719.patch.711d9378355e@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev> <332719.patch.711d9378355e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#discussion_r1721287735
X-GitHub-Login: Mic92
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

Since this could become a critical component of NixOS, it would be good if the bus factor eventually would get > 1 on the committers side of the repository.
