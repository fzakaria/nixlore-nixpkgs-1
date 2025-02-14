From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bounty: init at 0.1.0-unstable-25-01-29
Date: Fri, 14 Feb 2025 18:13:58 +0000
Message-ID: <377842.rc1956551997@nixpkgs.nixlore.dev>
In-Reply-To: <377842.rc1951844740@nixpkgs.nixlore.dev>
References: <377842@nixpkgs.nixlore.dev> <377842.rc1951844740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377842#discussion_r1956551997
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bounty/package.nix b/pkgs/by-name/bo/bounty/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ghbountybot";
> +    repo = "cli";
> +    rev = "a1c8e74b1373ef7e0cc0cef158eeec59d56623fc";
> +    hash = "sha256-sLbEGLvupDWk5FBdu4UZ4ohqMUK/HKAHhpB3oJwRA0c=";
> +  };
> +
> +  cargoHash = "sha256-q+lnEpTsNFuQYQlQGoxZ5vnFUTqGWRMqhK+20H9Ke0I=";

Yes but the cargo hash is getting a hash mismatch for me.
