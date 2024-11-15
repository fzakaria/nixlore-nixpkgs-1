From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add railsy at 0.1.1
Date: Fri, 15 Nov 2024 09:12:05 +0000
Message-ID: <356107.rc1843431824@nixpkgs.nixlore.dev>
In-Reply-To: <356107.patch.bd5cbefce445@nixpkgs.nixlore.dev>
References: <356107@nixpkgs.nixlore.dev> <356107.patch.bd5cbefce445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356107#discussion_r1843431824
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railsy/package.nix b/pkgs/by-name/ra/railsy/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "railsy";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mmkaram";
> +    repo = "railsy";
> +    rev = "ref/tags/v${version}";

When I tried building this, there is no such tag in the mmkaram/railsy repo, you'd need to add it, or use a commit as the `rev`
