From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc13: 13.3.0 -> 13.4.0
Date: Fri, 13 Jun 2025 01:54:28 +0000
Message-ID: <414678.c2968742157@nixpkgs.nixlore.dev>
In-Reply-To: <414678@nixpkgs.nixlore.dev>
References: <414678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414678#issuecomment-2968742157
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failure is new
```
gcc-aarch64-darwin> patching file gcc/d/Make-lang.in
gcc-aarch64-darwin> Hunk #1 FAILED at 64.
gcc-aarch64-darwin> 1 out of 1 hunk FAILED -- saving rejects to file gcc/d/Make-lang.in.rej
```

there multiple more of them
