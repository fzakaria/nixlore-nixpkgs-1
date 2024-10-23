From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rot: init at 2023.12.20
Date: Wed, 23 Oct 2024 20:40:15 +0000
Message-ID: <274793.rc1813518766@nixpkgs.nixlore.dev>
In-Reply-To: <274793.patch.14ad517abf45@nixpkgs.nixlore.dev>
References: <274793@nixpkgs.nixlore.dev> <274793.patch.14ad517abf45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274793#discussion_r1813518766
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rot/package.nix b/pkgs/by-name/ro/rot/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = (fetchFromGitHub {
> +    owner = "candiddev";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-TY98TzsmHzt4ZNHAVbepCmeA7LxOHkj2s9aRowHvdEQ=";
> +    fetchSubmodules = true;
> +  }).overrideAttrs (_: {

Source has been removed. Seems there are only binaries available now.
