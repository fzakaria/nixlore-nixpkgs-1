From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sat, 08 Feb 2025 13:08:56 +0000
Message-ID: <376969.rc1947784335@nixpkgs.nixlore.dev>
In-Reply-To: <376969.rc1947555720@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.rc1947555720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1947784335
X-GitHub-Login: OleMussmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OleMussmann";
> +    repo = "nps";
> +    tag = "v${version}";
> +    hash = "sha256-q/PkigsNAI7MCmeDFBMGuZJFXVL95pQCNOVhNvBH9dc=";
> +  };
> +
> +  cargoHash = "sha256-o+H7Dv8BH2cBqSiXCIYUveAL9KS5A0cbBI3E2Q9Thag=";

Thanks for the heads-up. Using `useFetchCargoVendor` and a regenerated `cargoHash` now.
