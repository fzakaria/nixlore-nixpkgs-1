From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tracee: 0.20.0 -> 0.22.3
Date: Mon, 04 Nov 2024 17:44:16 +0000
Message-ID: <353550.c2455334814@nixpkgs.nixlore.dev>
In-Reply-To: <353550@nixpkgs.nixlore.dev>
References: <353550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353550#issuecomment-2455334814
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR
The integration tests seem to be failing. I had a similar problem running `tracee` by hand

```
machine # {"level":"warn","ts":1730742151.0595255,"msg":"libbpf: prog 'syscall__execve_enter': failed to load: -13"}
machine # {"level":"warn","ts":1730742151.0625224,"msg":"libbpf: failed to load object ''"}
machine # {"level":"fatal","ts":1730742151.0639582,"msg":"Tracee runner failed","error":"cmd.Runner.Run: error initializing Tracee: ebpf.(*Tracee).Init: ebpf.(*Tracee).initBPF: failed to load BPF object: permission denied"}
```
