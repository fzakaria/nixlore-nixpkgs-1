From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Sun, 29 Oct 2023 15:53:21 +0000
Message-ID: <261848.c1784150599@nixpkgs.nixlore.dev>
In-Reply-To: <261848@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#issuecomment-1784150599
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry, was out-of-order for health reasons.)

I feel like we are having a big misunderstanding. I mean this is all not super important, but I don’t understand your point. I don’t want to discuss this ad nauseam, but I don’t think we are at a "let’s agree to disagree" point here, I feel like there is a confusion to clear here.

First, my argument is "I don’t want any formatter" is realistically a guarantee I can give. I spend hours working on every new hls release. I read all the changelogs, new plugins very rarely build without my intervention. The probability that a new formatter slips into our release without me noticing is next to nothing. (otoh, I don’t think it would be very bad.)

Second, even if we accept the point, that our list of formatters can go stale. I don’t see at all how this affects the defaults we are discussing. Can you explain to me why "install no known formatters" is affected worse than "only install ormolu" by the "we cannot guarantee that we have listed all formatters" problem?

My point is this: When we have 4 known formatters and we offer an option to control which one to install, then there are 16 different combinations, that we can offer. I believe a) the default has to be: enable all, b) all 16 possibilities should be offered to the user. Using a simple list which is populated by default seems like the obvious solution for that and I fail to see how that is confusing.

I don’t think an enum like you are suggesting will ease usability.
