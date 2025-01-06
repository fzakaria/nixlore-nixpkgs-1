From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] arpack: add ISO C binding and top arpack-mpi attribute
Date: Mon, 06 Jan 2025 13:10:13 +0000
Message-ID: <367463.c2573081125@nixpkgs.nixlore.dev>
In-Reply-To: <367463@nixpkgs.nixlore.dev>
References: <367463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367463#issuecomment-2573081125
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

useMpi fix for for master: https://github.com/NixOS/nixpkgs/pull/371421 would require https://github.com/NixOS/nixpkgs/commit/eeffd96dbd1fa95190b1e48022ff46fd3faf94cd  for tests to pass on 24.11
