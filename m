From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tex-fmt: init at 0.1.0
Date: Sun, 28 Apr 2024 15:47:51 +0000
Message-ID: <307295.rc1582206060@nixpkgs.nixlore.dev>
In-Reply-To: <307295.rc1582162139@nixpkgs.nixlore.dev>
References: <307295@nixpkgs.nixlore.dev> <307295.rc1582162139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307295#discussion_r1582206060
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tex-fmt/package.nix b/pkgs/by-name/te/tex-fmt/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tex-fmt";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wgunderwood";
> +    repo = "tex-fmt";
> +    rev = "v${version}";

Сonfused the repository with another one, sorry
