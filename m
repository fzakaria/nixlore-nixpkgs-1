From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rwalk: init at 0.9.0
Date: Thu, 19 Dec 2024 23:11:23 +0000
Message-ID: <366586.rc1893248551@nixpkgs.nixlore.dev>
In-Reply-To: <366586.patch.ca4582d41ffb@nixpkgs.nixlore.dev>
References: <366586@nixpkgs.nixlore.dev> <366586.patch.ca4582d41ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366586#discussion_r1893248551
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rw/rwalk/package.nix b/pkgs/by-name/rw/rwalk/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rwalk";
> +  version = "0.8.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "cestef";
> +    repo = "rwalk";
> +    rev = "v${version}";

`tag = "v${version}";`?
