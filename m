From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 09 Jul 2024 02:52:41 +0000
Message-ID: <311156.rc1669585102@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.2275343ee11f@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.2275343ee11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1669585102
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blessings/default.nix b/pkgs/development/python-modules/blessings/default.nix
> @@ -3,33 +3,35 @@
>    buildPythonPackage,
>    fetchPypi,
>    six,
> -  nose,
> +  pynose,

`pynose` violates the license and will be removed in https://github.com/NixOS/nixpkgs/pull/325669
If you need `nose` for testing, please disable tests in 3.12.
