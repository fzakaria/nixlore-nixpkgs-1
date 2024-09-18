From: "stephanschindel" <stephanschindel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lgogdownloader 3.12: terminate called after throwing an instance of 'std::length_error'
Date: Wed, 18 Sep 2024 16:04:42 +0000
Message-ID: <342829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342829
X-GitHub-Login: stephanschindel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
An assertion is called when trying to download a game from GOG.

### Steps To Reproduce
Steps to reproduce the behavior:
1. lgogdownloader --login
2. lgogdownloader --game some_game --download

### Expected behavior
Downloading the game assets.

### Additional context

```console
$ lgogdownloader --game wolfenstein_the_old_blood --download --language de
Getting game names (7/7) 38 / 38
terminate called after throwing an instance of 'std::length_error'
  what():  basic_string::_M_replace
Aborted (Speicherabzug geschrieben)
```

### Notify maintainers

@0x4A6F
@LudovicoPiero 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.05 (Uakari), 24.05.4997.086b448a5d54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342829
