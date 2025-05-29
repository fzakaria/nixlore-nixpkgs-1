From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitoxide: 0.42.0 -> 0.44.0
Date: Thu, 29 May 2025 19:18:17 +0000
Message-ID: <409462.c2920350672@nixpkgs.nixlore.dev>
In-Reply-To: <409462@nixpkgs.nixlore.dev>
References: <409462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409462#issuecomment-2920350672
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was looking for a home manager module for this, but doesn't look like there are any.

I don't think that gix is ready to replace git CLI now, but if you want to try a different approach to Git you could check out jujutsu, which uses gitoxide under the hood.

> Another thing, does it have push, pull and rebase implemented?

Doesn't seem to have full support: https://github.com/GitoxideLabs/gitoxide/blob/main/crate-status.md
