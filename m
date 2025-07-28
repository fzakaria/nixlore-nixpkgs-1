From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 19:25:17 +0000
Message-ID: <418255.c3128897060@nixpkgs.nixlore.dev>
In-Reply-To: <418255@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#issuecomment-3128897060
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/404169
indeed seems this was broken before. So yes, we should probably switch to `lastlog2` in hopes of also fixing musl. I suppose lastlog not being built is fine then. We still don't want the inf rec, but disabling lastlog on musl seems reasonable then.
