From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Fri, 02 Aug 2024 14:38:19 +0000
Message-ID: <314998.c2265548588@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2265548588
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a lot of overrides, you'll need them twice (qemu-utils + qemu-user), and in case of hostCpuTargets, they're also fairly complex. Putting that into a 41k line file, instead of 300 line file its actually related to, seems counterproductive.

I think the size of the file means it doesn't matter whether it ends up with a few lines of overrides, even if it's quite a lot, but duplicated complex option definitions is a fair argument.
