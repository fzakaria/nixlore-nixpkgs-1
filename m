From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlenavmap: init 3.0.16
Date: Sun, 30 Mar 2025 13:31:12 +0000
Message-ID: <394303.rc2020159076@nixpkgs.nixlore.dev>
In-Reply-To: <394303.rc2020063152@nixpkgs.nixlore.dev>
References: <394303@nixpkgs.nixlore.dev> <394303.rc2020063152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394303#discussion_r2020159076
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlenavmap/atools.nix b/pkgs/by-name/li/littlenavmap/atools.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "atools";
> +  version = "4.0.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "albar965";
> +    repo = "atools";
> +    rev = "v${version}";

Thanks, I updated the PR.
