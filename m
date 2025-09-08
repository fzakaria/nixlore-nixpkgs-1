From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Mon, 08 Sep 2025 20:44:06 +0000
Message-ID: <263295.c3267954838@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-3267954838
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 263295`
Commit: `a94b7d27761d6be5e9a6babf3215849809ef4d2d`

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
docker # [  269.260884] dockerd[878]: time=&quot;2025-09-08T20:43:43.771578340Z&quot; level=info msg=&quot;Layer sha256:a3f35910ea90c05594581fa87a35e4a4a5aab400ddf69ad7f79ed6b1e1c9a0ac cleaned up&quot;
docker # [  269.265244] dockerd[878]: time=&quot;2025-09-08T20:43:43.776303801Z&quot; level=info msg=&quot;Layer sha256:d07f16e20f117aa6116cacb42311c7af4095c20c1dd330bbd60ef284d88a19ac cleaned up&quot;
docker # [  269.267946] dockerd[878]: time=&quot;2025-09-08T20:43:43.779020627Z&quot; level=info msg=&quot;Layer sha256:7db6d8a15d22947a2aad21cbbb90d1a43c9de6610426e213a7409410df8e40a2 cleaned up&quot;
docker # [  269.270636] dockerd[878]: time=&quot;2025-09-08T20:43:43.781649173Z&quot; level=info msg=&quot;Layer sha256:48affc6d0256b97f056ee728920c579704516408efd39b10a077f40e28091856 cleaned up&quot;
docker # [  269.272092] dockerd[878]: time=&quot;2025-09-08T20:43:43.782788424Z&quot; level=info msg=&quot;Layer sha256:8f372e6b826972535906d237cc7fc18c035669abe7150ffc7d0e090d2aed1c06 cleaned up&quot;
docker # write /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/2czashy790lp6rk63d6chwdkjr6rdc3k-stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/2czashy790lp6rk63d6chwdkjr6rdc3k-stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)</pre>
