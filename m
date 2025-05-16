From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird: Calendar does not work
Date: Fri, 16 May 2025 01:29:35 +0000
Message-ID: <407300.c2885403418@nixpkgs.nixlore.dev>
In-Reply-To: <407300@nixpkgs.nixlore.dev>
References: <407300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407300#issuecomment-2885403418
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected it down to #406323 (cc: @mweinelt). I'll be downgrading to 4460400 for now, as that is the latest hydra eval that doesn't contain that PR.
