From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Thu, 30 Nov 2023 10:03:59 +0000
Message-ID: <270558.r1757075164@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#pullrequestreview-1757075164
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think we should be removing 28 already. Let's do that closer to next release.

While we should obviously not carry around old baggage forever, having the two most recent Emacs versions at once is not a huge burden. 28 certainly doesn't have a rotten smell yet if you know what I mean.

The 29 by default bump should have probably already happened. Whoops. cc @figsoda @RaitoBezarius do you think we can smuggle that into the release still or is it too late?

This needs a release note either way.
