From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit{,hub,lab}: passthru `rev` based on `tag`
Date: Tue, 31 Dec 2024 10:55:55 +0000
Message-ID: <369506.r2526374834@nixpkgs.nixlore.dev>
In-Reply-To: <369506@nixpkgs.nixlore.dev>
References: <369506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369506#pullrequestreview-2526374834
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nobody should depend on this for any load-bearing code IMHO but it doesn't hurt to expose it like this I guess.

I had a glance at the diff and it LGTM.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
