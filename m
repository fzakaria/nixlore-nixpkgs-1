From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-gc: Minor module fixups
Date: Sun, 21 Jan 2024 13:18:17 +0000
Message-ID: <282320.c1902626870@nixpkgs.nixlore.dev>
In-Reply-To: <282320@nixpkgs.nixlore.dev>
References: <282320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282320#issuecomment-1902626870
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated question: Is there a good reason why this calls `exec` and is wrapped in a bash script? Wouldn't it be better if it used `ExecStart` directly? Then we could save us this wrapping.
