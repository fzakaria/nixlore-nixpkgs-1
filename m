From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lima not supporting vz in Mac - works when compiled manually
Date: Mon, 18 Nov 2024 15:08:26 +0000
Message-ID: <346006.c2483323651@nixpkgs.nixlore.dev>
In-Reply-To: <346006@nixpkgs.nixlore.dev>
References: <346006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346006#issuecomment-2483323651
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is working in `unstable` already:

```shell
[nix-shell:~]$ limactl --version
limactl version 1.0.1

[nix-shell:~]$ limactl list
NAME       STATUS     SSH            VMTYPE    ARCH       CPUS    MEMORY    DISK      DIR
test       Stopped    127.0.0.1:0    vz        aarch64    4       4GiB      100GiB    ~/.lima/test

[nix-shell:~]$ limactl start test
...
INFO[0000] Starting the instance "test" with VM driver "vz" 
...
INFO[0001] [hostagent] [VZ] - vm state change: running  
...
INFO[0015] READY. Run `limactl shell test` to open the shell. 
```

Thanks!
