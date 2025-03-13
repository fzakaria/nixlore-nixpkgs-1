From: "atar13" <atar13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Thu, 13 Mar 2025 18:41:14 +0000
Message-ID: <388332.rc1994121657@nixpkgs.nixlore.dev>
In-Reply-To: <388332.rc1994064153@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.rc1994064153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1994121657
X-GitHub-Login: atar13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "soundalike";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "derat";
> +    repo = "soundalike";
> +    rev = "v${version}";

good catch!

rebased and updated here: https://github.com/NixOS/nixpkgs/pull/388332/commits/3e3e5c9e2ec7d227ff0e6e499fb4ada994d1c42b
