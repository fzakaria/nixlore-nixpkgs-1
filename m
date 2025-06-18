From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: add udevCheckHook
Date: Wed, 18 Jun 2025 12:28:13 +0000
Message-ID: <409564.c2984000786@nixpkgs.nixlore.dev>
In-Reply-To: <409564@nixpkgs.nixlore.dev>
References: <409564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409564#issuecomment-2984000786
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has introduced an infinite recursion in pkgsMusl.rsync. Do you have an opinion on what the right way to break the cycle would be?
