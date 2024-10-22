From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teams-for-linux: 1.11.0 -> 1.11.2
Date: Tue, 22 Oct 2024 15:44:26 +0000
Message-ID: <350497.c2429639613@nixpkgs.nixlore.dev>
In-Reply-To: <350497@nixpkgs.nixlore.dev>
References: <350497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350497#issuecomment-2429639613
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like aarch64 qemu failure on version check since I don't have native aarch64 and setuid configured right. Should be safe to ignore.

```bash
> Did not find version 1.11.2 in the output of the command /nix/store/1qn54srybqaqkany4w38s4r304r4z05g-teams-for-linux-1.11.2/bin/teams-for-linux --version
┃        > [1604:1022/154336.670370:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that {…
┃        > qemu: uncaught target signal 5 (Trace/breakpoint trap) - core dumped
