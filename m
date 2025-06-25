From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix a 17 year old bug by using --with-mantype=doc
Date: Wed, 25 Jun 2025 23:36:15 +0000
Message-ID: <419785.c3006526313@nixpkgs.nixlore.dev>
In-Reply-To: <419785@nixpkgs.nixlore.dev>
References: <419785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419785#issuecomment-3006526313
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we discussed a while ago how openssh is right on the edge of "mass rebuild." It tends to be more of a leaf package than other packages that cause a mass rebuild, but still isn't exactly a leaf package.

By default, we've just been going into master, because staging has the tendency to delay updates landing a lot, and sshd is exposed to the internet, so will need important updates more. Though, maybe the rule of thumb should really be "staging unless it's security or stability critical, then master."
