From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecc: fails to compile test file
Date: Mon, 10 Mar 2025 11:25:36 +0000
Message-ID: <388518.c2710263141@nixpkgs.nixlore.dev>
In-Reply-To: <388518@nixpkgs.nixlore.dev>
References: <388518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388518#issuecomment-2710263141
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the error in latest nixpkgs master

```
> ./result/bin/ecc-rs examp.c
INFO [ecc_rs::bpf_compiler] Compiling bpf object...
INFO [ecc_rs::bpf_compiler] Generating package json..
INFO [ecc_rs::bpf_compiler] Packing ebpf object and config into package.json...
```
```
> git rev-parse --revs-only HEAD
69c2bfd099a2c8f9f92e6e0fbafc8e373921b88f
```

With example file from [here](https://eunomia.dev/tutorials/1-helloworld/#basic-framework-of-ebpf-program:~:text=src/package.json...-,Hello%20World%20%2D%20minimal%20eBPF%20program,-We%20will%20start).
