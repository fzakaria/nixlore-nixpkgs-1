From: "dpolakovics" <dpolakovics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: sysbox
Date: Sun, 03 Dec 2023 18:02:40 +0000
Message-ID: <271901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271901
X-GitHub-Login: dpolakovics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Sysbox is an open-source and free container runtime (a specialized "runc"), originally developed by Nestybox ([acquired by Docker](https://www.docker.com/blog/docker-advances-container-isolation-and-workloads-with-acquisition-of-nestybox/) on 05/2022), that enhances containers in two key ways:
-  Improves container isolation:
-  Enables containers to run same workloads as VMs:

**Metadata**

* homepage URL: https://github.com/nestybox/sysbox
* source URL: https://github.com/nestybox/sysbox
* license: asl20
* platforms: linux

---

I tried to package it myself but run in an error when trying to start a container.
```
Error: OCI runtime error: /nix/store/ckn37vmabyab8ydr74v56hslh5y55rqc-sysbox-0.6.2-0/bin/sysbox-runc: time="2023-12-03T18:50:39+01:00" level=error msg="container_linux.go:424: starting container process caused: process_linux.go:607: container init caused: process_linux.go:578: handleReqOp caused: failed to mount /var/lib/containers/storage/overlay/a1e6e0b46daf0b17e60353e0fec2b89f7211a67b2e1b04fd988e3a9e2e71c649/merged: invalid argument"
```

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271901
