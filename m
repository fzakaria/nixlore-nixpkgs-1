From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Thu, 12 Jun 2025 21:25:42 +0000
Message-ID: <415695.c2968196808@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2968196808
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the feedback, and it's exactly what we needed as a community. 

It has become evident and clear that relying on bot bumps, especially for browsers, might be a short term solution, but it'll only create problems later in the long term as issues keep piling up.

A taskforce for merging bot bumps of browsers can work in the short term, but if something breaks, it will likely be ignored as nobody will have the time to maintain all of 20+ browsers we have on Nixpkgs.

We also learned that we need to improve our existing CI and automation. Some of it (related to backports) are being worked on in https://github.com/NixOS/nixpkgs/pull/404408. We found that [some unmaintained browsers](https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962335756) can be considered for removal. 

So long and thanks again for all the fish! Closing this discussion.

Note that this doesn't mean we aren't open to new ideas to improve the situation.

A call to normal users: if you are regularly using a particular browser, consider reading our docs[^1][^2][^3] stepping up to be its maintainer! 

[^1]: https://nix.dev/
[^2]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[^3]: https://nixos.org/manual/nixpkgs/stable/
