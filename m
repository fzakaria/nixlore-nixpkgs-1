From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 14:04:00 +0000
Message-ID: <263308.rc1371829552@nixpkgs.nixlore.dev>
In-Reply-To: <263308.rc1371788579@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.rc1371788579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371829552
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/unwrapped.nix b/pkgs/applications/networking/cluster/nixops/unwrapped.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "nixops" ];
> +
> +  passthru.tests.nixops = nixosTests.nixops.unstable;
> +
> +  meta = with lib; {
> +    description = "NixOps is a tool for deploying to NixOS machines in a network or cloud";

Fixed.
