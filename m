From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: opentelemetry-ebpf-profiler
Date: Sat, 14 Dec 2024 16:45:17 +0000
Message-ID: <365213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365213
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

A description from [the repository README](https://github.com/open-telemetry/opentelemetry-ebpf-profiler?tab=readme-ov-file#readme):
> This repository implements a whole-system, cross-language profiler for Linux via eBPF.
>
>
>
>
> ### Core features and strengths
>
>
>
> - Implements the [experimental OTel profiling signal](https://github.com/open-telemetry/opentelemetry-proto/pull/534)
> - Very low CPU and memory overhead (1% CPU and 250MB memory are our upper limits in testing and the agent typically manages to stay way below that)
> - Support for native C/C++ executables without the need for DWARF debug information (by leveraging `.eh_frame` data as described in [US11604718B1](https://patents.google.com/patent/US11604718B1/en?inventor=thomas+dullien&oq=thomas+dullien))
> - Support profiling of system libraries **without frame pointers** and **without debug symbols on the host**.
> - Support for mixed stacktraces between runtimes - stacktraces go from Kernel space through unmodified system libraries all the way into high-level languages.
> - Support for native code (C/C++, Rust, Zig, Go, etc. without debug symbols on host)
> - Support for a broad set of HLLs (Hotspot JVM, Python, Ruby, PHP, Node.JS, V8, Perl), .NET is in preparation.
> - 100% non-intrusive: there's no need to load agents or libraries into the processes that are being profiled.
> - No need for any reconfiguration, instrumentation or restarts of HLL interpreters and VMs: the agent supports unwinding each of the supported languages in the default configuration.
> - ARM64 support for all unwinders except NodeJS.
> - Support for native `inline frames`, which provide insights into compiler optimizations and offer a higher precision of function call chains.
>
>

## Metadata

* homepage URL: https://opentelemetry.io/
* source URL: https://github.com/open-telemetry/opentelemetry-ebpf-profiler
* license: Apache-2.0
* platforms: Linux-only, amd64 & arm64

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365213
