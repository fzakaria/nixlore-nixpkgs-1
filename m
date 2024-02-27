From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Chainsaw
Date: Tue, 27 Feb 2024 21:10:01 +0000
Message-ID: <291892.rc1504994852@nixpkgs.nixlore.dev>
In-Reply-To: <291892.patch.461059627ae2@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev> <291892.patch.461059627ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892#discussion_r1504994852
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, buildGoModule, fetchFromGitHub }:

This `default.nix` file should be moved to `pkgs/by-name/ky/kyverno-chainsaw.package.nix`
