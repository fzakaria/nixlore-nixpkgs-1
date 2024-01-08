From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Mon, 08 Jan 2024 22:02:26 +0000
Message-ID: <278498.c1881891724@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1881891724
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--check` only works if you've already built that exact same output, you need to build it without `--check` first if you haven't done so yet.

Ahhh, right! Silly error from my side, when building before without `--check` it works fine. I'll hand the files to @D3vil0p3r and he'll update this. Thanks!
