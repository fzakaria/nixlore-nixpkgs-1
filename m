From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug on floorp browser (workspaces and keyboard shortcuts)
Date: Tue, 18 Jun 2024 15:48:20 +0000
Message-ID: <312383.c2176428886@nixpkgs.nixlore.dev>
In-Reply-To: <312383@nixpkgs.nixlore.dev>
References: <312383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312383#issuecomment-2176428886
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The private components repository has been archived and all the code has been moved back to the `Floorp-core` repository and re-licensed under MPL 2.0
>
> Can we expect a Floorp build with all the features in the next release, that is, `11.15.0`?

From a look over the changes - yes. There doesn't seem to be any (hidden) restrictions w.r.t the licensing somewhere, so it looks fine.

All that code should then be automatically built with the next release.

And just to quote myself from about a month ago:

> I have already had to deal enough with all these licensing shenigangs and pretty fed up at this point, if I'm honest. Because, who knows really, that they don't change the license again in a month or so.

Didn't I know, did I. At least it's for the better this time ..
