From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: always include util-linux mount
Date: Mon, 15 Sep 2025 11:34:20 +0000
Message-ID: <414391.c3291711267@nixpkgs.nixlore.dev>
In-Reply-To: <414391@nixpkgs.nixlore.dev>
References: <414391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414391#issuecomment-3291711267
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414391`
Commit: [`148d76c0b953ac8ad323def0e2cc2e8c183c6363`](https://github.com/NixOS/nixpkgs/commit/148d76c0b953ac8ad323def0e2cc2e8c183c6363) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/148d76c0b953ac8ad323def0e2cc2e8c183c6363..pull/414391/head))
Merge: [`268be8a1235d8c83e734c52b68568447e684c452`](https://github.com/NixOS/nixpkgs/commit/268be8a1235d8c83e734c52b68568447e684c452)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17730200904

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 4 packages built:

- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

Error logs: `x86_64-linux`

tests.devShellTools.nixos
<pre>docker # Adding manifests...
docker # Done.
docker # [  467.915771] dockerd[879]: time=&quot;2025-09-15T11:11:02.968108884Z&quot; level=info msg=&quot;Layer sha256:ceaac85cb0837ebe01ba634c9d6a06f9f876e012b3ea61535336d56937edeec2 cleaned up&quot;
docker # [  467.956261] dockerd[879]: time=&quot;2025-09-15T11:11:03.009333956Z&quot; level=info msg=&quot;Layer sha256:263c5a91d76cbe06ff38b36fa34afbafb8be02f8694a3d1c35a213c96abd1e94 cleaned up&quot;
docker # [  467.974753] dockerd[879]: time=&quot;2025-09-15T11:11:03.028036053Z&quot; level=info msg=&quot;Layer sha256:8dae808e589e787d98ff31a8f224aeb465ffb8461b062f9de79d930abb308b47 cleaned up&quot;
docker # [  467.993723] dockerd[879]: time=&quot;2025-09-15T11:11:03.046959129Z&quot; level=info msg=&quot;Layer sha256:2a44d47985b76bb6efb11a4b858967cefff20e246cae5b06d5b7eca11e78fe30 cleaned up&quot;
docker # [  468.001174] dockerd[879]: time=&quot;2025-09-15T11:11:03.054385771Z&quot; level=info msg=&quot;Layer sha256:2806b059b19eda00ba02bbe284c246777808c6865a8fb4811943238fb9372d30 cleaned up&quot;
docker # write /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
