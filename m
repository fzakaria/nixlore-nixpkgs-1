From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 08 Oct 2024 18:23:21 +0000
Message-ID: <344289.rc1792322039@nixpkgs.nixlore.dev>
In-Reply-To: <344289.patch.ed258c758cb4@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev> <344289.patch.ed258c758cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#discussion_r1792322039
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "golem";
> +  version = "1.0.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "golemcloud";
> +    repo = pname;
> +    rev = "v${version}";

prefer `refs/tags/v${version}`.
