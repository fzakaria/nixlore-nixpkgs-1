From: "kkharji" <kkharji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-host-cpu-only-for-vm-tests: stdenv-linux/setup: line 269: cd: build: No such file or directory
Date: Tue, 15 Apr 2025 04:05:48 +0000
Message-ID: <396998.c2803726754@nixpkgs.nixlore.dev>
In-Reply-To: <396998@nixpkgs.nixlore.dev>
References: <396998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396998#issuecomment-2803726754
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais thanks for trying to repoduce it, do you think by having my `/` mounted as tmpfs with noexec a direct cause of this?
