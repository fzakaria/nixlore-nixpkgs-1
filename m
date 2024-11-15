From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added railsy package
Date: Fri, 15 Nov 2024 08:12:18 +0000
Message-ID: <356092.rc1843355834@nixpkgs.nixlore.dev>
In-Reply-To: <356092.patch.d392db8766a0@nixpkgs.nixlore.dev>
References: <356092@nixpkgs.nixlore.dev> <356092.patch.d392db8766a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356092#discussion_r1843355834
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railsy/default.nix b/pkgs/by-name/ra/railsy/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "railsy";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mmkaram";
> +    repo = "railsy";
> +    rev = "v${version}";

`refs/tags/v${version}` is safer in the case of conflicting branch name
