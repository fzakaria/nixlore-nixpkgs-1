From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-indicator-network: 1.1.0 -> 1.1.1
Date: Thu, 05 Jun 2025 09:56:25 +0000
Message-ID: <412649.c2943528941@nixpkgs.nixlore.dev>
In-Reply-To: <412649@nixpkgs.nixlore.dev>
References: <412649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412649#issuecomment-2943528941
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux OfBorg please…

Tests checked:
- [x] `ayatana-indicators`
- [x] `lomiri.desktop-ayatana-indicator-network`

`nixosTests.lomiri.desktop-ayatana-indicator-network` on OfBorg aarch64-linux CI:
```
machine: waiting for unit multi-user.target
[...]
machine: (finished: waiting for unit multi-user.target, in 369.20 seconds)
subtest: lomiri starts
machine: waiting for success: pgrep -u alice -f 'lomiri --mode=full-shell'
[...]
machine # [  372.501289] systemd[1]: Startup finished in 1min 20.274s (kernel) + 4min 52.075s (userspace) = 6min 12.350s.
[...]
machine # [  675.707753] systemd[1112]: Starting Lomiri Shell...
[...]
machine: (finished: waiting for success: pgrep -u alice -f 'lomiri --mode=full-shell', in 349.01 seconds)
[...]
machine # [ 1065.791426] systemd[1112]: lomiri.service: State 'stop-sigterm' timed out. Killing.
machine # [ 1065.823775] systemd[1112]: lomiri.service: Killing process 1235 (.lomiri-wrapped) with signal SIGKILL.
machine # [ 1065.843097] systemd[1112]: lomiri.service: Killing process 1313 (.lomiri-wra-ust) with signal SIGKILL.
machine # [ 1065.860028] systemd[1112]: lomiri.service: Killing process 1314 (MirServerThread) with signal SIGKILL.
machine # [ 1065.875823] systemd[1112]: lomiri.service: Killing process 1315 (n/a) with signal SIGKILL.
machine # [ 1065.887606] systemd[1112]: lomiri.service: Killing process 1325 (n/a) with signal SIGKILL.
machine # [ 1065.901868] systemd[1112]: lomiri.service: Killing process 1326 (n/a) with signal SIGKILL.
machine # [ 1065.910630] systemd[1112]: lomiri.service: Killing process 1327 (n/a) with signal SIGKILL.
machine # [ 1065.919583] systemd[1112]: lomiri.service: Killing process 1328 (n/a) with signal SIGKILL.
machine # [ 1065.933609] systemd[1112]: lomiri.service: Killing process 1329 (n/a) with signal SIGKILL.
machine # [ 1065.942626] systemd[1112]: lomiri.service: Killing process 1330 (n/a) with signal SIGKILL.
machine # [ 1065.947465] systemd[1112]: lomiri.service: Killing process 1331 (n/a) with signal SIGKILL.
machine # [ 1065.955915] systemd[1112]: lomiri.service: Killing process 1389 (n/a) with signal SIGKILL.
machine # [ 1065.969708] systemd[1112]: lomiri.service: Killing process 1391 (n/a) with signal SIGKILL.
machine # [ 1065.977990] systemd[1112]: lomiri.service: Killing process 1392 (Thread (pooled)) with signal SIGKILL.
machine # [ 1068.774809] systemd[1112]: lomiri.service: Main process exited, code=killed, status=9/KILL
machine # [ 1070.997540] systemctl[1418]: Failed to start lal-application-end.target: Unit lal-application-end.target not found.
machine # [ 1071.157961] systemd[1112]: lomiri.service: Failed with result 'timeout'.
machine # [ 1071.205566] systemd[1112]: Failed to start Lomiri Shell.
machine # [ 1071.229012] systemd[1112]: lomiri.service: Consumed 2min 20.483s CPU time, 230.9M memory peak.
machine # [ 1071.288374] systemd[1112]: Reached target Current graphical user session.
machine # [ 1071.335565] systemctl[1221]: Job for lomiri.service failed because a timeout was exceeded.
```
I'm sorry but… this runner is just neither us*able* nor use*ful* anymore for this kind of test…

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412649`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- lomiri.lomiri
- lomiri.lomiri-calendar-app
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.teleports

Checked all `.passthru.tests`.
