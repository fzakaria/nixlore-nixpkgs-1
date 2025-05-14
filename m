From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 14 May 2025 04:04:36 +0000
Message-ID: <365890.c2878589462@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2878589462
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any NixOS tests that prove this all works in a more integration environment?

\- @philiptaron

Sorry for missing your question! NixOS tests don't work with Xen; the hypervisor causes the VM to instantly freeze as soon as soon as the system finishes booting. There is a way to virtualise Xen for testing, (Qubes did it with OpenQA, and Xen did it with `osstest`) but I haven't found a way to do it with the NixOS test infrastructure)
