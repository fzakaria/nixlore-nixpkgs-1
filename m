From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 25 Jun 2025 16:14:41 +0000
Message-ID: <419593.rc2167110505@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2166844866@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2166844866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2167110505
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plover/package.nix b/pkgs/by-name/pl/plover/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  version = "4.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "openstenoproject";
> +    repo = "plover";
> +    tag = "v${version}";
> +    sha256 = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";

Good catch. Not sure why I used sha256, I should know better lol. Also there should be a nixpkgs-vet check for that.

Edit: turns out I already opened an issue for that! https://github.com/NixOS/nixpkgs-vet/issues/116
