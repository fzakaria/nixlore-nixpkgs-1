From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Fri, 12 Apr 2024 10:32:24 +0000
Message-ID: <303074.c2051500231@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2051500231
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I still think that this should be documented _somewhere_.

Absolutely.

The problem is that we don't really have a place to properly document override flags yet. See https://github.com/NixOS/rfcs/pull/169 for progress on that.

Though in the mean time, we could at least document how to get specific things working and point users towards reading the source files to know which flags exist.

I don't have OneVPL working on my system, so I can't be of help here but if anyone has, it'd be great if you could expand the wiki on that topic :)

> However, if you don't think so that I guess this issue can be considred closed.

No I do think so and I also think that libvpl should be enabled in ffmpeg. I'd prefer to keep this issue open in case anyone has a solution.
