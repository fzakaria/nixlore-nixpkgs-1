From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 21:51:22 +0000
Message-ID: <347797.r2500814265@nixpkgs.nixlore.dev>
In-Reply-To: <347797@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#pullrequestreview-2500814265
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mostly some more nitpicks about `with`, I think the descriptions are much more concise now. I would be content to leave the descriptions as is for now and see how they look rendered on search/in the manual, making further adjustments if necessary - I'm not sure how or if you could render those locally for testing. 

I'm mostly trying to make things as clean as possible, since having readable code makes it much easier to debug and wrap your head around, since most repeated data is redundant - if I have an option with `type = types.str`, the `types.` doesn't convey any more valuable information. And since it's using `inherit`, it's still easy enough to tell where `str` came from since it's defined explicitly at the top of the file.
