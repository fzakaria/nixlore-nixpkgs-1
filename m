From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip3: 1.3.2 -> 1.4.0
Date: Thu, 07 Dec 2023 05:16:05 +0000
Message-ID: <272601.r1769193685@nixpkgs.nixlore.dev>
In-Reply-To: <272601@nixpkgs.nixlore.dev>
References: <272601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272601#pullrequestreview-1769193685
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested the `bzip3` binary using `echo asdf | bzip3 -e | bzip3 -d`, seems to be working fine.

Result of `nixpkgs-review pr 272601` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- bzip3
- bzip3.bin
- bzip3.dev
- ugrep

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
