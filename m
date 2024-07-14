From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: switch to cargoHash
Date: Sun, 14 Jul 2024 15:41:45 +0000
Message-ID: <327127.c2227390527@nixpkgs.nixlore.dev>
In-Reply-To: <327127@nixpkgs.nixlore.dev>
References: <327127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327127#issuecomment-2227390527
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the history of some of them shows that they had git dependency's at some point but did not switch away from vendoring Cargo.lock files after those where no longer included.
