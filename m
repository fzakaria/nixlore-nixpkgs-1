From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] distant: init at 0.20.0
Date: Tue, 26 Nov 2024 01:08:15 +0000
Message-ID: <358612.rc1857533811@nixpkgs.nixlore.dev>
In-Reply-To: <358612.rc1856765245@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev> <358612.rc1856765245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612#discussion_r1857533811
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distant/package.nix b/pkgs/by-name/di/distant/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "distant";
> +  version = "0.20.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "chipsenkbeil";
> +    repo = pname;
> +    rev = "v${version}";

I can't squash right now because I have some requested changes, still waiting for them to review it
