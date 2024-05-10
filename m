From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: increase file descriptor limit
Date: Fri, 10 May 2024 13:24:37 +0000
Message-ID: <310557.c2104605586@nixpkgs.nixlore.dev>
In-Reply-To: <310557@nixpkgs.nixlore.dev>
References: <310557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310557#issuecomment-2104605586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux [fails](https://logs.ofborg.org/?key=nixos/nixpkgs.310557&attempt_id=deff279d-9d91-4574-ab68-e3dc2cafcd4f) due to unrelated error also on master: https://hydra.nixos.org/job/nixpkgs/staging-next/python312Packages.chromadb.aarch64-linux
```
check whether the following modules can be imported: chromadb
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
```
