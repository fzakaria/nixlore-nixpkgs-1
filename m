From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unshieldv3: init at 0.2.2
Date: Thu, 24 Apr 2025 13:34:08 +0000
Message-ID: <401312.rc2058465100@nixpkgs.nixlore.dev>
In-Reply-To: <401312.rc2058163789@nixpkgs.nixlore.dev>
References: <401312@nixpkgs.nixlore.dev> <401312.rc2058163789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401312#discussion_r2058465100
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unshieldv3/package.nix b/pkgs/by-name/un/unshieldv3/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "unshieldv3";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "wfr";
> +    repo = "unshieldv3";
> +    rev = "v${finalAttrs.version}";

Good call, done.
