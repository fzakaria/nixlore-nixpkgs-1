From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Tue, 07 Jan 2025 13:14:10 +0000
Message-ID: <361006.c2575270204@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2575270204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO xdist should still be disabled, if it does not consistently work

I am not a big fan of that because without it the tests take a really long time and I would try to avoid it.

---

As already said earlier, I cannot reproduce this issue so it is probably some configuration issue like kernel or maybe sysctl settings. I really have no clue.
