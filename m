From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: implement a way to override a property based on its previous value
Date: Tue, 06 Feb 2024 15:26:24 +0000
Message-ID: <286578.c1930046163@nixpkgs.nixlore.dev>
In-Reply-To: <286578@nixpkgs.nixlore.dev>
References: <286578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286578#issuecomment-1930046163
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try it? I'm pretty sure it uses the next priority in line; not just mkDefault priority or something like that. I might have used "default" as a shortcut in an explanation.

You're right, I didn't try it, I just read your PR and saw that you moved to #157070 and that's what I based my opinion on.

> I'm not sure that we should have this. Encoding logic into priority numbers is ultimately just not an easy to understand concept, and it is not declarative. I've closed my own PR for this reason.

And what makes you feel like `mkPostMerge` is better? In my opinion it's more restrictive (thus being less useful, and the situations it is useful for have better solutions) while arguably being more complicated to explain, if anything. I agree that the concept is not declarative or "pure", but I don't understand what's more complicated about it than override already is. Unless you believe we shouldn't have override as a whole?
