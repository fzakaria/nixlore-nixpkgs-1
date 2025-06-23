From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_{13,14}{,_hardened}: remove
Date: Mon, 23 Jun 2025 12:21:47 +0000
Message-ID: <418956.c2996286351@nixpkgs.nixlore.dev>
In-Reply-To: <418956@nixpkgs.nixlore.dev>
References: <418956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418956#issuecomment-2996286351
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer to wait a bit more on 6.14.11 since 6.15.x-hardened hasn't been released yet, otherwise fine with 6.13.y removal

We'll be waiting a bit anyway, but I think we need to be trying to drop these as soon as they go EOL.  There's nothing hardened about a kernel that isn't getting security fixes.
