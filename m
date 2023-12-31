From: "YHNdnzj" <YHNdnzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: Remove systemd-gpt-auto-generator
Date: Sun, 31 Dec 2023 11:13:47 +0000
Message-ID: <277703.c1872923191@nixpkgs.nixlore.dev>
In-Reply-To: <277703@nixpkgs.nixlore.dev>
References: <277703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277703#issuecomment-1872923191
X-GitHub-Login: YHNdnzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `fstab-generator` will ignore the root FS when its on cmdline like that, but not if its in fstab. On the other hand, `gpt-auto` doesn't even *know* about the fstab file so it can't check there to ignore, so it can only use cmdline.

How? `root=fstab` works perfectly for the use case you mentioned.
