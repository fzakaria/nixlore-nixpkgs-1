From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: failed to prepare subPath
Date: Sat, 17 May 2025 21:59:55 +0000
Message-ID: <408044.c2888602032@nixpkgs.nixlore.dev>
In-Reply-To: <408044@nixpkgs.nixlore.dev>
References: <408044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408044#issuecomment-2888602032
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow thanks for the detailed report! Since the `mount` command with `--no-canonicalize` fails, this is probably related to https://github.com/NixOS/nixpkgs/pull/407810 (and thus also to https://github.com/NixOS/nixpkgs/pull/405952). There is a workaround proposed in https://github.com/NixOS/nixpkgs/pull/405952#issuecomment-2884777256, but it would also be great if you could check whether the changes in https://github.com/NixOS/nixpkgs/pull/407810 solve this problem.
