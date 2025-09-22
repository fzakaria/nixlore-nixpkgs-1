From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Mon, 22 Sep 2025 16:52:47 +0000
Message-ID: <398587.c3320171239@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3320171239
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398587`
Commit: `335ed6bfc79593d22e5b6b4a454fcd31370f57e0`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 1 test built:

- nixosTests.simple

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
docker # [  338.537369] dockerd[876]: time=&quot;2025-09-22T16:52:44.779318702Z&quot; level=info msg=&quot;Layer sha256:ceaac85cb0837ebe01ba634c9d6a06f9f876e012b3ea61535336d56937edeec2 cleaned up&quot;
docker # [  338.559525] dockerd[876]: time=&quot;2025-09-22T16:52:44.801903974Z&quot; level=info msg=&quot;Layer sha256:263c5a91d76cbe06ff38b36fa34afbafb8be02f8694a3d1c35a213c96abd1e94 cleaned up&quot;
docker # [  338.570438] dockerd[876]: time=&quot;2025-09-22T16:52:44.812916827Z&quot; level=info msg=&quot;Layer sha256:8dae808e589e787d98ff31a8f224aeb465ffb8461b062f9de79d930abb308b47 cleaned up&quot;
docker # [  338.579132] dockerd[876]: time=&quot;2025-09-22T16:52:44.821507304Z&quot; level=info msg=&quot;Layer sha256:2a44d47985b76bb6efb11a4b858967cefff20e246cae5b06d5b7eca11e78fe30 cleaned up&quot;
docker # [  338.582958] dockerd[876]: time=&quot;2025-09-22T16:52:44.825422327Z&quot; level=info msg=&quot;Layer sha256:2806b059b19eda00ba02bbe284c246777808c6865a8fb4811943238fb9372d30 cleaned up&quot;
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
(finished: cleanup, in 0.00 seconds)</pre>
