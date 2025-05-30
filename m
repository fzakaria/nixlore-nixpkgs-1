From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.14 -> 6.15
Date: Fri, 30 May 2025 14:15:38 +0000
Message-ID: <411295.c2922521467@nixpkgs.nixlore.dev>
In-Reply-To: <411295@nixpkgs.nixlore.dev>
References: <411295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411295#issuecomment-2922521467
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have started putting other things that rebuild each NixOS test through staging, like QEMU, so would probably be a good idea to do the same for strace in future.
