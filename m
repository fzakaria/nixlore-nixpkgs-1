From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copywrite: init at 0.19.0
Date: Sun, 03 Nov 2024 16:07:54 +0000
Message-ID: <349654.rc1827014110@nixpkgs.nixlore.dev>
In-Reply-To: <349654.rc1826948084@nixpkgs.nixlore.dev>
References: <349654@nixpkgs.nixlore.dev> <349654.rc1826948084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349654#discussion_r1827014110
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildGoModule rec {
> +  pname = "copywrite";
> +  version = "0.19.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = "copywrite";
> +    rev = "6ed520a710166c6094098b786c63f212604654a4"; # matches tag release

I would also much prefer to use the tagged revision, but without it I can't set the `shortRev`.
Initially I approached this differently, using the tagged revision, but discussing it in the official nix discord, this was the most preferred solution.
