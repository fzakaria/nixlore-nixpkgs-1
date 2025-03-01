From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdall-proxy: init at 0.15.5
Date: Sat, 01 Mar 2025 06:08:02 +0000
Message-ID: <385501.rc1976319876@nixpkgs.nixlore.dev>
In-Reply-To: <385501.rc1976315944@nixpkgs.nixlore.dev>
References: <385501@nixpkgs.nixlore.dev> <385501.rc1976315944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385501#discussion_r1976319876
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  fetchFromGitHub,
> +  buildGoModule,
> +  lib,
> +}:
> +let
> +  version = "0.15.5";

```
these 2 derivations will be built:
  /nix/store/fl9wp46zngxfl4z6yyj8j8mx1wdfpcgs-heimdall-proxy-0.15.7-go-modules.drv
  /nix/store/691q9bg40bqr1x4ypm612dn2l4piy0wl-heimdall-proxy-0.15.7.drv
building '/nix/store/fl9wp46zngxfl4z6yyj8j8mx1wdfpcgs-heimdall-proxy-0.15.7-go-modules.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/i5225h2a92jx9xj16x4jb6a9zflxpmsa-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
go: go.mod requires go >= 1.24.0 (running go 1.23.6; GOTOOLCHAIN=local)
error: builder for '/nix/store/fl9wp46zngxfl4z6yyj8j8mx1wdfpcgs-heimdall-proxy-0.15.7-go-modules.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/i5225h2a92jx9xj16x4jb6a9zflxpmsa-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > go: go.mod requires go >= 1.24.0 (running go 1.23.6; GOTOOLCHAIN=local)
       For full logs, run 'nix log /nix/store/fl9wp46zngxfl4z6yyj8j8mx1wdfpcgs-heimdall-proxy-0.15.7-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/691q9bg40bqr1x4ypm612dn2l4piy0wl-heimdall-proxy-0.15.7.drv' failed to build```
