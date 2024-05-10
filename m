From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: 3.5.5 -> 3.5.7
Date: Fri, 10 May 2024 06:21:51 +0000
Message-ID: <310403.r2049331208@nixpkgs.nixlore.dev>
In-Reply-To: <310403@nixpkgs.nixlore.dev>
References: <310403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310403#pullrequestreview-2049331208
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hmm..
```console
error: 1 dependencies of derivation '/nix/store/7v7rsg3zzijyf358lgviz0dhl7wlkhyf-review-shell.drv' failed to build
┏━ 1 Errors: 
┃ error: builder for '/nix/store/frawz1jl6d8zjycpk6740gl9xfrczg5d-hmcl-3.5.7.drv' failed with exit code 1;
┃        last 10 log lines:
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > no configure script, doing nothing
┃        > Running phase: buildPhase
┃        > no Makefile or custom buildPhase, doing nothing
┃        > Running phase: glibPreInstallPhase
┃        > Running phase: glibPreInstallPhase
┃        > Running phase: installPhase
┃        > install: cannot stat 'hmcl.png': No such file or directory
┃        For full logs, run 'nix log /nix/store/frawz1jl6d8zjycpk6740gl9xfrczg5d-hmcl-3.5.7.drv'.
```
