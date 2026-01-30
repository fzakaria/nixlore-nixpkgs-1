From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Fri, 30 Jan 2026 10:59:51 +0000
Message-ID: <404864.c3823119666@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3823119666
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, here is a branch where I've written up an entire `vmlinux.h` for systemd. It seems to load eBPF LSMs fine but I haven't tried unpriv containers on it https://github.com/dramforever/nixpkgs/commits/systemd-with-vmlinux-h
