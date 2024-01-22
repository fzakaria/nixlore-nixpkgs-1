From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add -Wno-error=format-overflow if isPower
Date: Mon, 22 Jan 2024 17:26:24 +0000
Message-ID: <282607.c1904472012@nixpkgs.nixlore.dev>
In-Reply-To: <282607@nixpkgs.nixlore.dev>
References: <282607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282607#issuecomment-1904472012
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a sign of a bigger problem? Can anyone try to execute some of the binaries produced (on riscv or power architectures), to make sure they're not just plain broken?

I'm booting the resulting systemd on a riscv board and it works fine. Could be just not hitting that code path.
