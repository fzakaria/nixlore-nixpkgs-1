From: "tennox" <tennox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-keeper: init at 0.27.0
Date: Mon, 18 Nov 2024 22:49:25 +0000
Message-ID: <352935.rc1847381149@nixpkgs.nixlore.dev>
In-Reply-To: <352935.rc1847022092@nixpkgs.nixlore.dev>
References: <352935@nixpkgs.nixlore.dev> <352935.rc1847022092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352935#discussion_r1847381149
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "task-keeper";
> +  version = "0.25.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "linux-china";
> +    repo = "task-keeper";
> +    rev = "8b6d5432289dcb90f21b5d2a5d0a0338aa4c95b1";

Great idea!

[Applied & updated to 0.27.0](https://github.com/NixOS/nixpkgs/pull/352935/commits/75f426b89d340913bb09ce7a2999149b701c9c67) (also had to figure out how to add openssl crate :roll_eyes:)
