From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Sun, 22 Dec 2024 22:12:01 +0000
Message-ID: <367466.rc1895074582@nixpkgs.nixlore.dev>
In-Reply-To: <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1895074582
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "restate";
> +  version = "1.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "restatedev";
> +    repo = "restate";
> +    rev = "v${version}";

`tag = "v${version}"`
