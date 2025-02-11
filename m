From: "charlieegan3" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opa-envoy-plugin: init at 1.1.0-envoy-1
Date: Tue, 11 Feb 2025 20:36:58 +0000
Message-ID: <381198.rc1951567559@nixpkgs.nixlore.dev>
In-Reply-To: <381198.rc1951324072@nixpkgs.nixlore.dev>
References: <381198@nixpkgs.nixlore.dev> <381198.rc1951324072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381198#discussion_r1951567559
X-GitHub-Login: charlieegan3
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

Good suggestion, thanks for the pointer. I have updated it!
