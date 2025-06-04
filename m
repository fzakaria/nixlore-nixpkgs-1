From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix cc and bintools
Date: Wed, 04 Jun 2025 11:52:56 +0000
Message-ID: <412540.r2896440826@nixpkgs.nixlore.dev>
In-Reply-To: <412540@nixpkgs.nixlore.dev>
References: <412540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412540#pullrequestreview-2896440826
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

at least hello builds again,

[nix-shell:~/.cache/nixpkgs-review/pr-412540-1/nixpkgs]$ nix-build -A pkgsZig.hello
/nix/store/mzxchgk8kaw5nvl05nccz4gvpgmdxpp6-hello-x86_64-unknown-linux-gnu-2.12.2

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
