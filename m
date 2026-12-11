From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: 0.1.0-unstable-2026-09-23 -> 0.1.1
Date: Fri, 11 Dec 2026 07:04:37 +0000
Message-ID: <600612.c7612871735@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612#issuecomment-7612871735
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211070437.7prGwW0wXL2JVX6EJcADdPfz1xL_znpZIX5nt_Hp7tM@z>

The supported CPU list in upstream https://github.com/intel/intel-lpmd/blob/b35a559868932a05523137623a90f9b855bb6d86/src/lpmd_cpu.c#L18-L32 only contains Alder Lake and later hybrid CPUs, all of which are 64-bit.
In theory, it might be possible to install a 32-bit system on these CPUs, but the kernel requirements in the upstream README include x86_64-only features, `CONFIG_INT340X_THERMAL` https://github.com/intel/intel-lpmd/blob/b35a559868932a05523137623a90f9b855bb6d86/README.md?plain=1#L62.
