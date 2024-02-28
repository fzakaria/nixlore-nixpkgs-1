From: "Sanskarzz" <Sanskarzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Chainsaw
Date: Wed, 28 Feb 2024 03:34:52 +0000
Message-ID: <291892.rc1505310760@nixpkgs.nixlore.dev>
In-Reply-To: <291892.rc1504994852@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev> <291892.rc1504994852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892#discussion_r1505310760
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, buildGoModule, fetchFromGitHub }:

`default.nix` file should be moved to `pkgs/applications/networking/cluster/kyverno-chainsaw/kyverno-chainsaw.package.nix` is this correct
