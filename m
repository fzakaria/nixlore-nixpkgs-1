From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Wed, 04 Jun 2025 19:56:38 +0000
Message-ID: <411530.rc2127336037@nixpkgs.nixlore.dev>
In-Reply-To: <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2127336037
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/encrypted-dns-server.nix b/nixos/tests/encrypted-dns-server.nix
> @@ -0,0 +1,35 @@
> +import ./make-test-python.nix (
> +  { pkgs, ... }:
> +  let
> +    dnscryptServicePort = 5443;
> +  in
> +  {
> +    name = "encrypted-dns-server";

The test should be also added to the package as `passthru.tests.encrypted-dns-server`
