From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golink: init at 0-unstable-2024-01-26
Date: Sat, 27 Jan 2024 12:09:36 +0000
Message-ID: <284228.rc1468451183@nixpkgs.nixlore.dev>
In-Reply-To: <284228.patch.011f72c152ed@nixpkgs.nixlore.dev>
References: <284228@nixpkgs.nixlore.dev> <284228.patch.011f72c152ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284228#discussion_r1468451183
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golink/package.nix b/pkgs/by-name/go/golink/package.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "golink";
> +  version = "unstable-2024-01-26";

version must start with a digit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
