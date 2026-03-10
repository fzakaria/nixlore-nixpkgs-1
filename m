From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbird: the final config files are world-readable (not from /nix/store)
Date: Tue, 10 Mar 2026 13:41:21 +0000
Message-ID: <371286.c4031469645@nixpkgs.nixlore.dev>
In-Reply-To: <371286@nixpkgs.nixlore.dev>
References: <371286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371286#issuecomment-4031469645
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand the problem? Since the parent directory is unreadable it should not matter that the file is accessible since only the root user can enter the directory?
