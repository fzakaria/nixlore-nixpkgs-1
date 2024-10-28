From: "kiriwalawren" <kiriwalawren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.pulumi segmentation fault
Date: Mon, 28 Oct 2024 15:26:13 +0000
Message-ID: <351751.c2441906287@nixpkgs.nixlore.dev>
In-Reply-To: <351751@nixpkgs.nixlore.dev>
References: <351751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351751#issuecomment-2441906287
X-GitHub-Login: kiriwalawren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are also having a build error with pulumi, but my message is different:

```bash
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/md3mrqqhv01vypm3hprpzxw4l8qi7cn1-pulumi-3.122.0.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8ivlsqblr4r2z3317r7lscxvbp9hbmmv-pulumi
source root is pulumi/pkg
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/928ny7w2l22jva8i0wpfjpckjijzx5dm-6dba7192d134d3b6f7e26dee9205711ccc736fa7.patch
patching file cmd/pulumi/new_ai_test.go
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./authhelpers
Building subPackage ./backend
Building subPackage ./backend/display
Building subPackage ./backend/display/internal/terminal
Building subPackage ./backend/filestate
Building subPackage ./backend/httpstate
Building subPackage ./backend/httpstate/client
Building subPackage ./backend/state
Building subPackage ./cmd/pulumi
# github.com/pulumi/pulumi/pkg/v3/cmd/pulumi
link: github.com/pgavlin/text/internal/bytealg: invalid reference to internal/bytealg.MaxLen
```
