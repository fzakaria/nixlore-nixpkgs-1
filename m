From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` fails with `Out of memory: Killed process...`
Date: Fri, 01 Dec 2023 08:01:57 +0000
Message-ID: <271280.c1835644525@nixpkgs.nixlore.dev>
In-Reply-To: <271280@nixpkgs.nixlore.dev>
References: <271280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271280#issuecomment-1835644525
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and I just found `nixos-rebuild` accepts a `--max-jobs` switch so you could use that without having to build a system with a different configuration first!
Edit: Also try `--cores` even if it is not explicitly noted in the manpage.
