From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate nixos modules to networking.hosts
Date: Sat, 07 Jun 2025 17:38:56 +0000
Message-ID: <414780.c2952793599@nixpkgs.nixlore.dev>
In-Reply-To: <414780@nixpkgs.nixlore.dev>
References: <414780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414780#issuecomment-2952793599
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests built successfully on nix community linux builder..

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/414780/merge#nixosTests.kubernetes.dns-multi-node --print-out-paths
/nix/store/3sag9grqi74v8sf4k9f94pvl2xjwyf8f-vm-test-run-kubernetes-dns-multinode

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/master#nixosTests.kubernetes.rbac-single-node --print-out-paths
/nix/store/ykhzag3wlfp9xz555zp3val6bb0gsf0l-vm-test-run-kubernetes-rbac-singlenode

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/master#nixosTests.kubernetes.rbac-multi-node --print-out-paths
/nix/store/rypj7gqcq7fi2vds5whgdz6shmr44xqq-vm-test-run-kubernetes-rbac-multinode


[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/master#nixosTests.kubernetes.dns-multi-node --print-out-paths
/nix/store/p6njkf9w9ywb34q1nsk801pvh2vcyi1w-vm-test-run-kubernetes-dns-multinode
```
```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/414780/merge#nixosTests.containers-hosts --print-out-paths
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
/nix/store/pqhggz01m4x45yjaslzqbiwysicdprdz-vm-test-run-containers-hosts
```
```

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/414780/merge#nixosTests.gitlab --print-build-logs --print-out-paths
/nix/store/jq0zihw1cg5hbhq318mj7p4h0jippc5x-vm-test-run-gitlab
```
