From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opa-envoy-plugin: init at 1.1.0-envoy-1
Date: Tue, 11 Feb 2025 17:54:14 +0000
Message-ID: <381198.rc1951324072@nixpkgs.nixlore.dev>
In-Reply-To: <381198.patch.3a142c5ca1af@nixpkgs.nixlore.dev>
References: <381198@nixpkgs.nixlore.dev> <381198.patch.3a142c5ca1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381198#discussion_r1951324072
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +buildGoModule rec {
> +  pname = "opa-envoy-plugin";
> +  version = "1.1.0-envoy-1";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-policy-agent";
> +    repo = "opa-envoy-plugin";
> +    rev = "v${version}";

use tag instead please
