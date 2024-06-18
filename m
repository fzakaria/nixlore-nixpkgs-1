From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: 0.44.1 -> 0.45.0
Date: Tue, 18 Jun 2024 12:25:05 +0000
Message-ID: <320532.rc1644378301@nixpkgs.nixlore.dev>
In-Reply-To: <320532.rc1644342059@nixpkgs.nixlore.dev>
References: <320532@nixpkgs.nixlore.dev> <320532.rc1644342059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320532#discussion_r1644378301
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
> @@ -79,14 +77,12 @@ buildPythonPackage rec {
>      jsonschema
>      matplotlib
>      numpy
> -    opencensus
> -    opencensus-ext-azure

Done (along other optional dependencies).
