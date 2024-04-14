From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castero: init at 0.9.5
Date: Sun, 14 Apr 2024 06:18:28 +0000
Message-ID: <303771.rc1564497244@nixpkgs.nixlore.dev>
In-Reply-To: <303771.patch.87ef9f4b1598@nixpkgs.nixlore.dev>
References: <303771@nixpkgs.nixlore.dev> <303771.patch.87ef9f4b1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303771#discussion_r1564497244
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castero/package.nix b/pkgs/by-name/ca/castero/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "castero";
> +  version = "0.9.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "xgi";
> +    repo = "castero";
> +    rev = "refs/tags/v${version}";

This should work with only `rev = "v${version}";` if there is actually a tag.
