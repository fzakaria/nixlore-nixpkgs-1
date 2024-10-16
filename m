From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc: wrong PYTHONPATH
Date: Wed, 16 Oct 2024 16:56:57 +0000
Message-ID: <348354.c2417402731@nixpkgs.nixlore.dev>
In-Reply-To: <348354@nixpkgs.nixlore.dev>
References: <348354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348354#issuecomment-2417402731
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's seeming like maybe most NixOS users are on unstable

I mix and match but we've been years without the bcc python package so I think it's more of a "very few people try to actually use bcc" thing.

I see no reason not to backport this now we know someone actually cares about this, so I've opened https://github.com/NixOS/nixpkgs/pull/349088 -- it'll (probably) make it to stable eventually. Until then that workaround is probably a good idea.

Thanks!
