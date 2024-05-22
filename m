From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd: 13.4 -> 14.1
Date: Wed, 22 May 2024 21:34:21 +0000
Message-ID: <303969.c2125791802@nixpkgs.nixlore.dev>
In-Reply-To: <303969@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969#issuecomment-2125791802
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a pity that this is being held back so long, especially for a first time contributor.

FWIW, in my local overlay I've just updated the version and the hash and that works fine. I would suggest doing just that (not changing the fetcher or URL at all) and then if someone wants to change the blessed source that can be a separate PR.
