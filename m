From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-show-player: init at 0.6.4
Date: Tue, 10 Dec 2024 23:27:50 +0000
Message-ID: <362243.rc1879067241@nixpkgs.nixlore.dev>
In-Reply-To: <362243.rc1876775102@nixpkgs.nixlore.dev>
References: <362243@nixpkgs.nixlore.dev> <362243.rc1876775102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362243#discussion_r1879067241
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-show-player/package.nix b/pkgs/by-name/li/linux-show-player/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  # 3.13 is unsupported for now
> +  disabled = with python3.pkgs; pythonOlder "3.8" || pythonAtLeast "3.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "FrancescoCeruti";
> +    repo = "linux-show-player";
> +    tag = "v${version}";
> +    hash = "sha256-HDL3oL2N3nneXs37N/UPil8RwN1pC0sU23xVtGfOrb0=";

Did they move the tag or something...? Bleh
