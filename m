From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Move package definition into by-name directory
Date: Sat, 07 Sep 2024 01:44:04 +0000
Message-ID: <338675.c2334993321@nixpkgs.nixlore.dev>
In-Reply-To: <338675@nixpkgs.nixlore.dev>
References: <338675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338675#issuecomment-2334993321
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to finish that work, but Things™ happened, and now I'm involved in something completely different and don't have time to finish the automated migration just yet :upside_down_face:, sorry for the unexpected delay!

So I think it's totally fair to move packages manually by now, especially since there's the merge bot now that depends on it. I'll submit a PR to update the contributor guidelines, they weren't originally written with all of this in mind.

And if somebody would like to help out with the automated migration, check out https://github.com/NixOS/nixpkgs-vet/issues/56. It's totally doable, but it needs a bit of elbow grease. I'll get to it eventually if nobody else does, though it might still take some time.
