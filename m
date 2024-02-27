From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 6.1 -> 6.6
Date: Tue, 27 Feb 2024 21:06:06 +0000
Message-ID: <285845.c1967588182@nixpkgs.nixlore.dev>
In-Reply-To: <285845@nixpkgs.nixlore.dev>
References: <285845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285845#issuecomment-1967588182
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to fix the nfs3 test (I think we should, but I don't know anything about NFS), the first bad commit is https://git.kernel.org/linus/bfca7a6f0c75f5d97f5efc2c80cca55bdbf5f79a, which looks like a clue.
