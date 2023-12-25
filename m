From: "v411e" <v411e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yubioath-flutter
Date: Mon, 25 Dec 2023 17:32:50 +0000
Message-ID: <276412.c1869063967@nixpkgs.nixlore.dev>
In-Reply-To: <276412@nixpkgs.nixlore.dev>
References: <276412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276412#issuecomment-1869063967
X-GitHub-Login: v411e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here with localsend

```
> nix log '/nix/store/72bjd7x50y8f95hsvjhnbphjk5xgcykd-localsend-1.12.0-dart-deps-list.json.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/xmirdp6khwp3caxkf1wg6pp5l2fj5rx0-source
source root is source/app
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
Resolving dependencies...
! permission_handler_windows 0.1.2 from git https://github.com/localsend/permission_handler_windows_noop.git at fc09b7 (overridden)
Got dependencies!
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
The Flutter SDK is not available.
```
