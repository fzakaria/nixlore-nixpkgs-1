From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Thu, 24 Apr 2025 22:05:52 +0000
Message-ID: <399356.c2828968108@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2828968108
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, `./beepertexts.desktop` should work (at least I would guess that, since `src` is set to the extracted contents)

Wow, that would make much more sense! Let me give it a try. @timon-schelling in that case I think we would still want the `postExtract` in `wrapType2` so we can collapse everything into `wrapType2` and make it much easier to follow.
