From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbtemulator: init at 1.22.0
Date: Fri, 22 Mar 2024 20:56:33 +0000
Message-ID: <298044.c2015895868@nixpkgs.nixlore.dev>
In-Reply-To: <298044@nixpkgs.nixlore.dev>
References: <298044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298044#issuecomment-2015895868
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build this and got this problem:
```
$ nix run github:nixos/nixpkgs?ref=pull/298044/head#cbtemulator -L
cbtemulator> Running phase: unpackPhase
cbtemulator> unpacking source archive /nix/store/fr9lkc63nviqcwy6s83i1pg53fqffh3h-source
cbtemulator> source root is source
cbtemulator> Running phase: patchPhase
cbtemulator> Running phase: updateAutotoolsGnuConfigScriptsPhase
cbtemulator> Running phase: configurePhase
cbtemulator> Running phase: buildPhase
cbtemulator> go: 'go mod vendor' cannot be run in workspace mode. Run 'go work vendor' to vendor the workspace or set 'GOWORK=off' to exit workspace mode.
error: builder for '/nix/store/l2kx177461hmki26ir5qz327ys71hxql-cbtemulator-1.22.0-go-modules.drv' failed with exit code 1;
```
