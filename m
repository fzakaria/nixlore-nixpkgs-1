From: "ejgallego" <ejgallego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: memprof-limits
Date: Sun, 31 Mar 2024 13:52:23 +0000
Message-ID: <300480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300480
X-GitHub-Login: ejgallego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Memprof-limits — Memory limits, allocation limits, and thread cancellation for OCaml

Memprof-limits is an implementation of (per-thread) global memory limits, (per-thread) allocation limits, and cancellation of CPU-bound threads, for OCaml. Memprof-limits interrupts a computation by raising an exception asynchronously and offers features to recover from them such as interrupt-safe resources.

This library is important for the development of OCaml interactive stuff.

**Metadata**

* homepage URL: https://gitlab.com/gadmm/memprof-limits
* source URL: https://gitlab.com/gadmm/memprof-limits
* license: `LGPL3`
* platforms: unix, linux, darwin, windows

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300480
