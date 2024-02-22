From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: 0.9.0 -> 0.10.0
Date: Thu, 22 Feb 2024 13:05:23 +0000
Message-ID: <290627.r1895807401@nixpkgs.nixlore.dev>
In-Reply-To: <290627@nixpkgs.nixlore.dev>
References: <290627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290627#pullrequestreview-1895807401
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested launching `swaync` and sending a notification to it, worked flawlessly.

As usual:
```console
╰─λ ./results/swaynotificationcenter/bin/swaync-client --version
swaync 0.10.0
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
