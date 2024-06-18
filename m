From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: 0.44.1 -> 0.45.0
Date: Tue, 18 Jun 2024 11:56:18 +0000
Message-ID: <320532.rc1644342059@nixpkgs.nixlore.dev>
In-Reply-To: <320532.patch.1ad3336fe847@nixpkgs.nixlore.dev>
References: <320532@nixpkgs.nixlore.dev> <320532.patch.1ad3336fe847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320532#discussion_r1644342059
X-GitHub-Login: natsukium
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

Could you add these dependencies to `optional-dependencies`?
https://github.com/microsoft/Qcodes/compare/refs/tags/v0.44.1...v0.45.0#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711
