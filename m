From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-06-24
Date: Wed, 03 Jul 2024 12:45:30 +0000
Message-ID: <322145.c2205994040@nixpkgs.nixlore.dev>
In-Reply-To: <322145@nixpkgs.nixlore.dev>
References: <322145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322145#issuecomment-2205994040
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>- [ ] `nodejs` on *-darwin still unresolved (maybe PR https://github.com/NixOS/nixpkgs/pull/262124 addresses that, I don't know)

The PR builds on *-darwin with sandbox enabled (and is **ready for review**), so unless there are some other breaking changes in staging-next, it should fix *-darwin and v{18,22} builds for Node.js.
