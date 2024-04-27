From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 27 Apr 2024 05:31:37 +0000
Message-ID: <307074.rc1581735871@nixpkgs.nixlore.dev>
In-Reply-To: <307074.patch.880ad2fa4858@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.patch.880ad2fa4858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1581735871
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/package.nix b/pkgs/by-name/te/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +pkgs.stdenv.mkDerivation {
> +  pname = "temp-throttle";
> +  version = "3.01";
> +  src = pkgs.fetchFromGitHub {
> +    owner = "Sepero";
> +    repo = "temp-throttle";
> +    rev = "fd4a429a3cba0eb980f91c81e9ef5bd70f4d94c2";

Please create a tag/release in the upstream repo, and refer to it like this:
`rev = "v${version}";`
