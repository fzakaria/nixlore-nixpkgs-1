From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.elevenlabs: fix meta.changelog
Date: Tue, 10 Dec 2024 22:37:32 +0000
Message-ID: <362692.c2533095626@nixpkgs.nixlore.dev>
In-Reply-To: <362692@nixpkgs.nixlore.dev>
References: <362692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362692#issuecomment-2533095626
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we don't want to use `src.tag` then we also shouldn't use `src.rev`

Correct.

> but that's very common

Commonality does not imply adequacy.

> I'm happy to change it once there's consensus on removing both.

I don't think we need broad consensus to realise that it's better to not depend on src's internals and stop doing it wherever possible.

> depending on `tag` is no worse nor no better than depending on `rev`,

That's not what's done here. The change is from depending on version to depending on src's internals.

> only exposing `rev` means that those who _do_ depend on it are likely to have to post-process it back in an awkward way

As mentioned, I'm totally fine with exposing it.

> The fact remains that _today_ a great many packages have this linkage.

I don't see how that's an argument to continue doing it.

> We should have this discussion on some other issue than this PR.

Agreed but I'd still prefer if this PR didn't do it.

> It seems quite related to the `pname` / `version` discussion that happens in many issues.

I don't know of this issue you speak of. Could you enlighten me?

That pname+version should be used over name has pretty much been consensus for many years now, so that can't be it.
