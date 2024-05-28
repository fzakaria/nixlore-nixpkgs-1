From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 06:10:45 +0000
Message-ID: <315149.c2134417150@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134417150
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had written it earlier: [#315149 (comment)](https://github.com/NixOS/nixpkgs/pull/315149#discussion_r1616297246)
> 

That implementation is not the same as @linyinfeng's duo to the trailing `/share/fonts` in `paths = cfg.fontPackages; }}/share/fonts`.
