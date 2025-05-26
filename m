From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Mon, 26 May 2025 17:24:02 +0000
Message-ID: <408290.c2910316786@nixpkgs.nixlore.dev>
In-Reply-To: <408290@nixpkgs.nixlore.dev>
References: <408290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408290#issuecomment-2910316786
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408290`
Commit: `3c29d959b3e9ce676308fe04f8792837dfc6b564`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nerdlog

---

Error logs: `x86_64-darwin`

nerdlog
<pre>Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/nerdlog
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/dimonomid/nerdlog/cmd/nerdlog	1.244s
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-nerdlog-1.7.2.drv-0/ in /nix/store/aa72vvii7gqairgrzl9v403rg91c1mvq-nerdlog-1.7.2...
patching script interpreter paths in /nix/store/aa72vvii7gqairgrzl9v403rg91c1mvq-nerdlog-1.7.2
stripping (with command strip and flags -S) in  /nix/store/aa72vvii7gqairgrzl9v403rg91c1mvq-nerdlog-1.7.2/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 1.7.2 in the output of the command /nix/store/aa72vvii7gqairgrzl9v403rg91c1mvq-nerdlog-1.7.2/bin/nerdlog --version
Error getting home dir: $HOME is not defined</pre>
