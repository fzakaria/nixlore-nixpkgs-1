From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doge: 3.6.0 -> 3.7.0
Date: Sat, 27 Jan 2024 01:39:39 +0000
Message-ID: <284141.rc1468274123@nixpkgs.nixlore.dev>
In-Reply-To: <284141.patch.27656b614fde@nixpkgs.nixlore.dev>
References: <284141@nixpkgs.nixlore.dev> <284141.patch.27656b614fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284141#discussion_r1468274123
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doge/package.nix b/pkgs/by-name/do/doge/package.nix
> @@ -6,22 +6,18 @@
>  }:
>  python3Packages.buildPythonPackage rec {

this should be buildPythonApplication
