From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: add extra passthru
Date: Sun, 01 Jun 2025 08:20:40 +0000
Message-ID: <412568.c2926799307@nixpkgs.nixlore.dev>
In-Reply-To: <412568@nixpkgs.nixlore.dev>
References: <412568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412568#issuecomment-2926799307
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > BTW, I think `passthru` is a better name than `extraPassthru`.
> 
> I just tried to keep things consistent with `extraMeta` (which I don't know why it was called that way, either). I don't mind either name, but I'd like to hear what the other maintainers prefer as well and possibly agree on one of them.

Yeah, I agree. I wouldn't have called it `extraMeta` either, but there's not much point changing it now, and it's good to be consistent with `extraPassthru`.
