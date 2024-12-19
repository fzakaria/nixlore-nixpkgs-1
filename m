From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashell: init at 0.3.1
Date: Thu, 19 Dec 2024 23:10:32 +0000
Message-ID: <366601.rc1893247678@nixpkgs.nixlore.dev>
In-Reply-To: <366601.patch.c6f2f8b736c3@nixpkgs.nixlore.dev>
References: <366601@nixpkgs.nixlore.dev> <366601.patch.c6f2f8b736c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366601#discussion_r1893247678
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ashell";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "MalpenZibo";
> +    repo = "ashell";
> +    rev = version;

`tag = `?
