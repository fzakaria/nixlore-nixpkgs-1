From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cross-seed: init module
Date: Wed, 19 Feb 2025 15:34:18 +0000
Message-ID: <383409.rc1961906651@nixpkgs.nixlore.dev>
In-Reply-To: <383409.patch.3b3bced9c5da@nixpkgs.nixlore.dev>
References: <383409@nixpkgs.nixlore.dev> <383409.patch.3b3bced9c5da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383409#discussion_r1961906651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -253,6 +253,7 @@ in {
>    curl-impersonate = handleTest ./curl-impersonate.nix {};
>    custom-ca = handleTest ./custom-ca.nix {};
>    croc = handleTest ./croc.nix {};
> +  cross-seed = handleTest ./cross-seed.nix {};

Please use the newer runTest
