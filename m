From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gow: init at unstable-2023-10-26
Date: Fri, 15 Nov 2024 21:40:05 +0000
Message-ID: <283553.rc1844541542@nixpkgs.nixlore.dev>
In-Reply-To: <283553.patch.e9318a03a805@nixpkgs.nixlore.dev>
References: <283553@nixpkgs.nixlore.dev> <283553.patch.e9318a03a805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283553#discussion_r1844541542
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  vendorHash = "sha256-Xw9V7bYaSfu5kA2505wmef2Ns/Y0RHKbZHUkvCtVNSM=";
> +
> +  meta = with lib; {
> +    description = "Missing watch mode for Go commands. Watch Go files and execute a command like 'go run' or 'go test'";
> +    homepage = "https://github.com/mitranim/gow";
> +    platforms = platforms.linux ++ platforms.darwin;
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ endocrimes ];

You have removed yourself from maintainers in #307323. Therefore this PR can't be merged as it fails to evaluate the meta attributes
