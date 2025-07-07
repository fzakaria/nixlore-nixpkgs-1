From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcagent: init at 0.1.0
Date: Mon, 07 Jul 2025 10:54:08 +0000
Message-ID: <422575.rc2189708171@nixpkgs.nixlore.dev>
In-Reply-To: <422575.rc2189011755@nixpkgs.nixlore.dev>
References: <422575@nixpkgs.nixlore.dev> <422575.rc2189011755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422575#discussion_r2189708171
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcagent/package.nix b/pkgs/by-name/lc/lcagent/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "lcagent";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "librecast";
> +    repo = "lcagent";
> +    rev = "${finalAttrs.version}";

ah right.
