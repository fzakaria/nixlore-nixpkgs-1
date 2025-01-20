From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/readeck + nixos/readeck: init
Date: Mon, 20 Jan 2025 21:15:07 +0000
Message-ID: <370354.rc1922849773@nixpkgs.nixlore.dev>
In-Reply-To: <370354.rc1922849577@nixpkgs.nixlore.dev>
References: <370354@nixpkgs.nixlore.dev> <370354.rc1922849577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370354#discussion_r1922849773
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  pname = "readeck";
> +  version = "0.17.1";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "readeck";
> +    repo = "readeck";
> +    rev = version;

Oh wait. I don't know if this is working with `fetchFromGitea`!
