From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi.packages.youtube: 7.0.1 -> 7.0.2.2
Date: Sat, 21 Oct 2023 10:38:24 +0000
Message-ID: <262257.c1773748058@nixpkgs.nixlore.dev>
In-Reply-To: <262257@nixpkgs.nixlore.dev>
References: <262257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262257#issuecomment-1773748058
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Oct 20, 2023 at 02:28:28PM -0700, Aaron Andersen wrote:
> oh did they drop this addon from the officially included repo finally?

I'm not really sure what the background story here is. At the very least
the official repository doesn't have an up-to-date version for the Nexus
branch anymore. I couldn't find a particular reason why that is in their
issue tracker or anywhere else though.

For me though, the official 7.0.1 version doesn't work nowadays anymore,
whereas the 7.0.2.2 version does. So ultimately, I feel like we need to
adapt regardless of the background story if the addon should continue to
be useful.

> should we use is `fetchFromGitHub`?

The reason why I didn't use `fetchFromGitHub` is mostly that I'm instead
using the artifacts attached to the release themselves, and to the best
of my knowledge the helper function has no way to access these. That
being said, the only difference between the official release artifact
and `fetchFromGitHub` is an extraneous README.md file when using the
latter.

Let me know what you think -- I'm happy to convert to `fetchFromGitHub`
if you think it's preferable.
