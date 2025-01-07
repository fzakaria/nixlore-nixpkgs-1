From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 3.80 -> 3.82
Date: Tue, 07 Jan 2025 02:31:06 +0000
Message-ID: <371650.c2574275201@nixpkgs.nixlore.dev>
In-Reply-To: <371650@nixpkgs.nixlore.dev>
References: <371650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371650#issuecomment-2574275201
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/i6a7jbz84y2774y98bb2ad4sjs1s5hjr-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./weed
buildPhase completed in 45 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/seaweedfs/seaweedfs/weed/cluster	0.405s
ok  	github.com/seaweedfs/seaweedfs/weed/cluster/lock_manager	0.687s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-seaweedfs-3.81.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x640
FAIL	github.com/seaweedfs/seaweedfs/weed/command	1.067s
FAIL
```
