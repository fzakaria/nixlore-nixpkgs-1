From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Sun, 15 Jun 2025 13:37:48 +0000
Message-ID: <416213.rc2148000093@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143633383@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143633383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2148000093
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -88,7 +88,7 @@ buildPythonPackage rec {
>      "google.oauth2"
>    ];
>  
> -  pytestFlagsArray = [
> +  pytestFlags = [
>      # cryptography 44 compat issue
>      "--deselect=tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"
>    ];

Addressed.
