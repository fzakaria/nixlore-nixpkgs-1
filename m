From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Sat, 04 May 2024 14:21:52 +0000
Message-ID: <305307.rc1589995335@nixpkgs.nixlore.dev>
In-Reply-To: <305307.patch.402e098817da@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.patch.402e098817da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1589995335
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf.nix b/nixos/tests/stirling-pdf.nix
> @@ -0,0 +1,22 @@
> +import ./make-test-python.nix (
> +  { lib, ... }:
> +
> +  {
> +    name = "uptime-kuma";

this looks like a mistake?
