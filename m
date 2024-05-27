From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-eco: added fetchpatch; modernize
Date: Mon, 27 May 2024 09:37:30 +0000
Message-ID: <314534.rc1615793797@nixpkgs.nixlore.dev>
In-Reply-To: <314534.patch.072363fc3e40@nixpkgs.nixlore.dev>
References: <314534@nixpkgs.nixlore.dev> <314534.patch.072363fc3e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314534#discussion_r1615793797
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-eco/package.nix b/pkgs/by-name/gh/gh-eco/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "0.1.3";
> +in
> +buildGoModule {
> +  pname = "gh-eco";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "coloradocolby";

The repo is now https://github.com/jrnxf/gh-eco

Do you think you can update this in this PR too ?
