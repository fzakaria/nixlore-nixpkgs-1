From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv-bubblewrap: Bind symlinks as symlinks in `/etc`
Date: Fri, 29 Dec 2023 07:48:08 +0000
Message-ID: <267504.c1871816854@nixpkgs.nixlore.dev>
In-Reply-To: <267504@nixpkgs.nixlore.dev>
References: <267504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267504#issuecomment-1871816854
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to feel sorry; I just haven't gotten around to reviewing it yet.

What would potential downsides of this approach be? Wouldn't this introduce a snapshot of partially stale state into the container?
