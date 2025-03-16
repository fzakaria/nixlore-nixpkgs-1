From: "ulic-youthlic" <ulic-youthlic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dioxionary: init at 1.1.4
Date: Sun, 16 Mar 2025 01:48:46 +0000
Message-ID: <390260.rc1997457990@nixpkgs.nixlore.dev>
In-Reply-To: <390260.rc1997456757@nixpkgs.nixlore.dev>
References: <390260@nixpkgs.nixlore.dev> <390260.rc1997456757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390260#discussion_r1997457990
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxionary/package.nix b/pkgs/by-name/di/dioxionary/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "dioxionary";
> +  version = "1.1.0";
> +  src = fetchFromGitHub {
> +    owner = "vaaandark";
> +    repo = "dioxionary";
> +    rev = "v${version}";
> +    sha256 = "sha256-8d1Ap3LERsRVJEtJhrVAr2CNTvxuUBb5Y4fJAvmvry4=";

suggestion accepted. thx
