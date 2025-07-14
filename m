From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jjk.jjk: init at 0.8.1
Date: Mon, 14 Jul 2025 08:37:31 +0000
Message-ID: <419028.rc2204224891@nixpkgs.nixlore.dev>
In-Reply-To: <419028.rc2162045416@nixpkgs.nixlore.dev>
References: <419028@nixpkgs.nixlore.dev> <419028.rc2162045416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419028#discussion_r2204224891
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    nativeBuildInputs = [
> +      zig.hook
> +    ];
> +    sourceRoot = "${src.name}/src/fakeeditor";
> +    passthru.mainProgram = "fakeeditor";
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {

@emaryn you recently looked at https://github.com/NixOS/nixpkgs/pull/410618, very similar pr. Could you also take a look here?
