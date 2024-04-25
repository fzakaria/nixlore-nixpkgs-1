From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: `## devspec` for machine readable development/maintenance metadata
Date: Thu, 25 Apr 2024 15:00:31 +0000
Message-ID: <306506.c2077468813@nixpkgs.nixlore.dev>
In-Reply-To: <306506@nixpkgs.nixlore.dev>
References: <306506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306506#issuecomment-2077468813
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an interesting idea, but it is a bit less capable.
- not applicable to files that are already executable
- limits the usefulness of the executable bit when looking for scripts that actually do something
- not as easy to have multiple test commands; not impossible but harder to shoehorn that into a single shebang

More subjectively, I also expect that bundling it with the other attributes makes it a nice, coherent experience that's similar to the package `tests` and `meta` attributes.
