From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.atopile: init at 0.2.69
Date: Sat, 15 Mar 2025 15:20:46 +0000
Message-ID: <387962.rc1996971342@nixpkgs.nixlore.dev>
In-Reply-To: <387962.patch.573098527b58@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev> <387962.patch.573098527b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962#discussion_r1996971342
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart-schema/default.nix b/pkgs/development/python-modules/quart-schema/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "quart-schema";
> +  version = "0.21.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pgjones";
> +    repo = "quart-schema";
> +    tag = "0.21.0";

Why not `rec` and `tag = version`?
