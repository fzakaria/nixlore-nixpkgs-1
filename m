From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: 9.1.21 -> 9.2.5
Date: Sun, 07 Jul 2024 18:28:02 +0000
Message-ID: <325280.c2212531749@nixpkgs.nixlore.dev>
In-Reply-To: <325280@nixpkgs.nixlore.dev>
References: <325280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325280#issuecomment-2212531749
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@barakber according to git history you originally upgraded swi-prolog from 7.6.4 to 8.1.4 back in 2019 (990acf7025a32c5f235a58468487d54fd511dbc8), along with various improvements to the packaging. This switched the version of swi-prolog in nixpkgs from stable to devel.

In this PR I am going back to tracking stable. I think it makes more sense to track stable, as this allows more easy backporting of fixes. Since we're going from 9.1.21 to 9.2.5, this should be a mostly clean upgrade path for people (as clean as it can be from a development version anyway).
I wasn't really sure why this change to use devel was made in the first place. Do you remember? And do you have objections to this switch back to stable?
