From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.98.0 -> 4.99.0
Date: Thu, 30 Nov 2023 23:17:09 +0000
Message-ID: <268489.c1834711071@nixpkgs.nixlore.dev>
In-Reply-To: <268489@nixpkgs.nixlore.dev>
References: <268489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268489#issuecomment-1834711071
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While at it dropped local patch as upstream does not retain hostname and build user by default.

Would you mind splitting that out into a separate commit?  It will make it easier if people on exotic platforms need to revert/bisect around it.  Both commits can stay in the same PR.  Thanks!
