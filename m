From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsx: init at 4.19.3
Date: Sun, 23 Mar 2025 15:25:40 +0000
Message-ID: <391467.rc2009145241@nixpkgs.nixlore.dev>
In-Reply-To: <391467.rc2008752425@nixpkgs.nixlore.dev>
References: <391467@nixpkgs.nixlore.dev> <391467.rc2008752425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391467#discussion_r2009145241
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    ln -s $out/lib/tsx/dist/cli.mjs $out/bin/tsx
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = tsx;

Done. Tried to run regular test suite but it had too many failures for me to understand while no broken functionality
