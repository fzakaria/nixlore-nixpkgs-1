From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CONFIG_BT_HCIUART_BCM
Date: Sun, 30 Jun 2024 07:22:55 +0000
Message-ID: <322964.c2198463505@nixpkgs.nixlore.dev>
In-Reply-To: <322964@nixpkgs.nixlore.dev>
References: <322964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322964#issuecomment-2198463505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ok. I have staging now cached on my machine and can test the building kernels now anyhow.
This is what I run:

```
nix-review pr 322964 --package-regex 'linuxPackages.*kernel'
```
