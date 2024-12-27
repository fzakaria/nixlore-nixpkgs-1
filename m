From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Fri, 27 Dec 2024 17:15:45 +0000
Message-ID: <355973.c2563886281@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2563886281
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like it would be best for this to expose the appropriate `rev`?

You couldn't use `src.rev` for (e.g.) `meta.changelog` in that case, as it would equal to `refs/heads/...`. I think the current approach prevents such misuses, even though it is a bit unintuitive.
