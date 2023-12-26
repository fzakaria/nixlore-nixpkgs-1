From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yubioath-flutter
Date: Tue, 26 Dec 2023 17:17:03 +0000
Message-ID: <276412.c1869673876@nixpkgs.nixlore.dev>
In-Reply-To: <276412@nixpkgs.nixlore.dev>
References: <276412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276412#issuecomment-1869673876
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still failing for me.

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.7-zen1, NixOS, 24.05 (Uakari), 24.05.20231219.54aac08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

(This is actually not accurate, I'm using flakes that source from nixos-unstable.)

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/8vm4mcm7j05jpaywqs259vgx781jxzky-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
'/nix/store/yhkl29rlrxvizgzw7382zzpgrvb58f7q-yubioath-flutter-6.2.0-dart-deps/pubspec/pubspec.lock' -> './pubspec.lock'
Resolving dependencies...
! intl 0.18.1 (overridden in ./pubspec_overrides.yaml)
Got dependencies!
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
The Flutter SDK is not available.
```
