From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 18:54:30 +0000
Message-ID: <418255.c3128567912@nixpkgs.nixlore.dev>
In-Reply-To: <418255@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#issuecomment-3128567912
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, seems musl still fails (this time not inf rec): `meson.build:423:4: ERROR: Problem encountered: pam_lastlog module is enabled but logwtmp() is not available`
> 
> Not sure how to fix this now. We might have to just disable `pam_lastlog` and try to do the `lastlog2` transition instead


Did this ever work? 

https://www.openwall.com/lists/musl/2013/12/04/11 seems to suggest this has been an issue for more than a decade.
