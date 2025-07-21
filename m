From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Mon, 21 Jul 2025 09:44:03 +0000
Message-ID: <423262.c3095946024@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3095946024
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git-scm.com/docs/git-maintenance
this is also very helpful for nixpkgs as it speeds up normal commands by a lot since it prefetches data in the background

there are a few things that are amazing for these big monorepos, sparse checkouts also come to mind if you are only working on a small subset of files
