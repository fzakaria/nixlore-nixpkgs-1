From: "Peefy" <Peefy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl-cli: init at 0.8.5
Date: Mon, 08 Apr 2024 06:04:52 +0000
Message-ID: <302488.rc1555263921@nixpkgs.nixlore.dev>
In-Reply-To: <302488.rc1555257026@nixpkgs.nixlore.dev>
References: <302488@nixpkgs.nixlore.dev> <302488.rc1555257026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302488#discussion_r1555263921
X-GitHub-Login: Peefy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ldflags = [
> +    "-X=kcl-lang.io/cli/pkg/version.version=${version}"
> +  ];
> +
> +  subPackages = [ "cmd/kcl" ];
> +
> +  meta = with lib; {
> +    description = "The KCL Command Line Interface (CLI";

Thank you! I've updated the package file and maintainer file.
