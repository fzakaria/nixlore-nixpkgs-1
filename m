From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback wanted: Enable git by default
Date: Tue, 09 Jul 2024 21:52:35 +0000
Message-ID: <325924.c2218794132@nixpkgs.nixlore.dev>
In-Reply-To: <325924@nixpkgs.nixlore.dev>
References: <325924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325924#issuecomment-2218794132
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not per-se against it but I don't see the value in doing it now globally - maybe planning it for the next stable release?

I'd hardly expect a PR like this to be merged quickly :)

Next stable would be optimistic.

> Esp. now as there is nix and lix which could take different directions

I haven't heard of lix. Mind sharing a link?

> > Is this maybe about flakes requiring git? Than we could make this depended on settings.experimental containing flakes instead.
>
> Agree, makes sense to me 👍🏻

Since this is a smaller change that seems to be easier to agree on, I'll make a PR for that too.
