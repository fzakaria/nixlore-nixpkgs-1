From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Mon, 23 Jun 2025 06:42:06 +0000
Message-ID: <418688.rc2160832222@nixpkgs.nixlore.dev>
In-Reply-To: <418688.rc2160613096@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev> <418688.rc2160613096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#discussion_r2160832222
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/root/default.nix b/pkgs/development/python-modules/root/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  buildPythonPackage,
> +  python,
> +  root,

Right! I have fixed that.
