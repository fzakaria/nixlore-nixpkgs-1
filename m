From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddcci-plasmoid: init at 0.1.10
Date: Mon, 29 Jan 2024 11:59:58 +0000
Message-ID: <283006.c1914548401@nixpkgs.nixlore.dev>
In-Reply-To: <283006@nixpkgs.nixlore.dev>
References: <283006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283006#issuecomment-1914548401
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need this? You can override powerdevil to handle DDC/CI, or use the kernel module.

It seems to me that kernel module has undefined behavior at system boot (at least on my system it either loads or it doesn't 50/50).
```
ddcci 11-0037: core device [6e] probe failed: -19
```
`ddcutil` with plasmoid works well.
