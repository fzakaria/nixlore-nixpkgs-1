From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debos: init at 1.1.5
Date: Fri, 21 Feb 2025 19:51:10 +0000
Message-ID: <376345.c2675416911@nixpkgs.nixlore.dev>
In-Reply-To: <376345@nixpkgs.nixlore.dev>
References: <376345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376345#issuecomment-2675416911
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> Building subPackage .
       > Building subPackage ./actions
       > Building subPackage ./cmd/debos
       > buildPhase completed in 2 minutes 50 seconds
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/lv9a0aw3jyi834zv57aragqn6wlbxq94-debos-1.1.4-unstable-2025-02-18
       > shrinking /nix/store/lv9a0aw3jyi834zv57aragqn6wlbxq94-debos-1.1.4-unstable-2025-02-18/bin/debos
       > checking for references to /build/ in /nix/store/lv9a0aw3jyi834zv57aragqn6wlbxq94-debos-1.1.4-unstable-2025-02-18...
       > patching script interpreter paths in /nix/store/lv9a0aw3jyi834zv57aragqn6wlbxq94-debos-1.1.4-unstable-2025-02-18
       > stripping (with command strip and flags -S -p) in  /nix/store/lv9a0aw3jyi834zv57aragqn6wlbxq94-debos-1.1.4-unstable-2025-02-18/bin
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 1.1.4-unstable-2025-02-18 in the output of the command /nix/store/lv9a0aw3jyi834zv57aragqn6wlbxq94-debos-1.1.4-unstable-2025-02-18/bin/debos --version
       > debos v1.1.4
```
