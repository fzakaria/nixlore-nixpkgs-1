From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.4.6 -> 1.4.7
Date: Tue, 05 Nov 2024 22:46:28 +0000
Message-ID: <352349.c2458293006@nixpkgs.nixlore.dev>
In-Reply-To: <352349@nixpkgs.nixlore.dev>
References: <352349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352349#issuecomment-2458293006
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks for checking & merging!

@06kellyjac thanks for the update; hopefully it'll stabilize a bit at some point.. Most libbpf users embed the repo but I know at least bcc/bpftrace have been receptive to upstreaming such changes (default to submodule but through a build option/env var/whatever allow using distro lib); perhaps tracee would also accept something similar?
