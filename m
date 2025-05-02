From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 02 May 2025 20:37:32 +0000
Message-ID: <329496.rc2072125228@nixpkgs.nixlore.dev>
In-Reply-To: <329496.rc2071089214@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.rc2071089214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2072125228
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lemurs.nix b/nixos/tests/lemurs.nix
> @@ -0,0 +1,45 @@
> +import ./make-test-python.nix (
> +  {
> +    pkgs,
> +    latestKernel ? false,

removed
