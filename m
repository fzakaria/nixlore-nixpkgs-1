From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-install not work combined with system.etc.overlay.enable
Date: Tue, 10 Dec 2024 20:53:50 +0000
Message-ID: <364006.c2532869400@nixpkgs.nixlore.dev>
In-Reply-To: <364006@nixpkgs.nixlore.dev>
References: <364006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364006#issuecomment-2532869400
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that we don't have `/proc` inside the chroot?

```
umount: failed to parse /proc/self/mountinfo: No such file or directory
```
