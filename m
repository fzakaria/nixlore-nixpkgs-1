From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dictd: treat SIGTERM exit status as success
Date: Sat, 29 Jun 2024 07:33:43 +0000
Message-ID: <323020.r2149383576@nixpkgs.nixlore.dev>
In-Reply-To: <323020@nixpkgs.nixlore.dev>
References: <323020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323020#pullrequestreview-2149383576
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems a bit weird to me — I'd be surprised to learn programs would have special SIGTERM handling.  What's special about dictd here that it needs this and other daemons don't?
