From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 19 Oct 2025 15:46:06 +0000
Message-ID: <424188.rc2443370766@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.4dfe211a7de9@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.4dfe211a7de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2443370766
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rustical.nix b/nixos/tests/rustical.nix
> @@ -0,0 +1,20 @@
> +{ ... }:
> +{
> +  name = "rustical";

Could this test be registered in `pkgs.rustical.passthru.tests` as well?
