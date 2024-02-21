From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnsproxy: 0.54.0 -> 0.65.0
Date: Wed, 21 Feb 2024 08:50:53 +0000
Message-ID: <288686.c1956162057@nixpkgs.nixlore.dev>
In-Reply-To: <288686@nixpkgs.nixlore.dev>
References: <288686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288686#issuecomment-1956162057
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the contribution. Unfortunately, I can't build this with `nixpkgs-review pr 288686`. The error is

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/aq86n4vd0ihdgilvpq0fcvls80za08nx-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Building subPackage .
go: go.mod requires go >= 1.21.7 (running go 1.21.6; GOTOOLCHAIN=local)
```
