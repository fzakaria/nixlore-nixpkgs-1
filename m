From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-25.05] zed-editor: 0.189.5 -> 0.193.3
Date: Fri, 11 Jul 2025 12:30:26 +0000
Message-ID: <424297.c3062147880@nixpkgs.nixlore.dev>
In-Reply-To: <424297@nixpkgs.nixlore.dev>
References: <424297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424297#issuecomment-3062147880
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oof, sorry, that's on me. I was wondering why stable is so behind, and thought that someone forgot to backport the commits, but that wasn't the case. I'll try to do better in the future

We were trying to get upstream to give us a bit more time with MSRV bumps, but as can be seen in #423935 they are still jumping the gun on day one. :')

Upstream issue for reference: https://github.com/zed-industries/zed/issues/17402
