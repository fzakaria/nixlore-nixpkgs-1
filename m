From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter_rust_bridge_codegen: init a 2.6.0
Date: Mon, 25 Nov 2024 20:33:28 +0000
Message-ID: <356576.rc1857311295@nixpkgs.nixlore.dev>
In-Reply-To: <356576.patch.de031293aa0f@nixpkgs.nixlore.dev>
References: <356576@nixpkgs.nixlore.dev> <356576.patch.de031293aa0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356576#discussion_r1857311295
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  logLevel = "debug";
> +  checkFlags = [
> +    # Disabled because these tests need a different version of anyhow than the package itself
> +    "--skip=tests::test_execute_generate_on_frb_example_dart_minimal"
> +    "--skip=tests::test_execute_generate_on_frb_example_pure_dart"
> +  ];
> +
> +  meta = {

Please set `mainProgram` if applicable
