From: "kkharji" <kkharji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-host-cpu-only-for-vm-tests: stdenv-linux/setup: line 269: cd: build: No such file or directory
Date: Sun, 20 Apr 2025 05:09:47 +0000
Message-ID: <396998.c2816996849@nixpkgs.nixlore.dev>
In-Reply-To: <396998@nixpkgs.nixlore.dev>
References: <396998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396998#issuecomment-2816996849
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the direct cause was having noexec, it is now build successfully.

Thanks @alyssais for your time in helping me debug this 🙏
