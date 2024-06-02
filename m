From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.1.2 -> 2.2.0; {nixf,nixt}: init
Date: Sun, 02 Jun 2024 08:08:54 +0000
Message-ID: <316394.r2092238970@nixpkgs.nixlore.dev>
In-Reply-To: <316394@nixpkgs.nixlore.dev>
References: <316394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316394#pullrequestreview-2092238970
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice stuff, I've learned quite a bunch of stuff by reading this PR.

I might not be the right person to tell if using this is the best pattern to abstract the common attributes, but it looks pretty cool.

I also notice that `nix-update-script` is gone, would it be a good idea to restore it?
