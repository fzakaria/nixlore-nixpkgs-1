From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Fri, 06 Jun 2025 15:06:55 +0000
Message-ID: <350065.rc2132372467@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2132372467
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shoko.nix b/nixos/tests/shoko.nix
> @@ -0,0 +1,18 @@
> +import ./make-test-python.nix (

This import is redundant and unwanted. See [handleTest -> runTest](https://github.com/NixOS/nixpkgs/issues/386873#:~:text=Remove%20any%20import,the%20callback%20function.).
