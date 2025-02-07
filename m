From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-httpbin: init at 2.15.0
Date: Fri, 07 Feb 2025 23:50:34 +0000
Message-ID: <358551.rc1947333167@nixpkgs.nixlore.dev>
In-Reply-To: <358551.patch.b2c278a0826c@nixpkgs.nixlore.dev>
References: <358551@nixpkgs.nixlore.dev> <358551.patch.b2c278a0826c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358551#discussion_r1947333167
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-httpbin/package.nix b/pkgs/by-name/go/go-httpbin/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule {
> +  inherit version;
> +  pname = "go-httpbin";
> +
> +  src = fetchFromGitHub {
> +    owner = "mccutchen";
> +    repo = "go-httpbin";
> +    rev = "v${version}";

use tag
