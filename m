From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix /bin/sleep in systemd service
Date: Mon, 07 Apr 2025 03:11:04 +0000
Message-ID: <395760.c2781913008@nixpkgs.nixlore.dev>
In-Reply-To: <395760@nixpkgs.nixlore.dev>
References: <395760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395760#issuecomment-2781913008
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test can be a _little_ flaky -- the OfBorg failure for `x86_64-linux` was likely caused by that and not this PR. The test worked fine for me locally first try, no issues (see comment above).
