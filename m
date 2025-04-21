From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.holoviews: cleanup, skip failing test
Date: Mon, 21 Apr 2025 23:16:22 +0000
Message-ID: <400680.rc2053095380@nixpkgs.nixlore.dev>
In-Reply-To: <400680.rc2053094342@nixpkgs.nixlore.dev>
References: <400680@nixpkgs.nixlore.dev> <400680.rc2053094342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400680#discussion_r2053095380
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
> @@ -70,12 +69,16 @@ buildPythonPackage rec {
>      "test_server_dynamicmap_with_dims"
>      "test_server_dynamicmap_with_stream"
>      "test_server_dynamicmap_with_stream_dims"
> +
> +    # ModuleNotFoundError: No module named 'param'

~~It already is.~~

EDIT: I thought you said "Why not `param` in `dependencies`?".
