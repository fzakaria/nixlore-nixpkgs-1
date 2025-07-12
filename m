From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peertube: 7.0.1 -> 7.2.1
Date: Sat, 12 Jul 2025 12:41:58 +0000
Message-ID: <397648.c3065265589@nixpkgs.nixlore.dev>
In-Reply-To: <397648@nixpkgs.nixlore.dev>
References: <397648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397648#issuecomment-3065265589
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not fix the peertube crashes on upload for me, `@spawn` is not a system call set that exists (https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#SystemCallFilter=). So adding it doesn't do anything.
