From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agdaPackages.standard-library: 1.7.3 -> 2.0
Date: Wed, 27 Dec 2023 00:17:28 +0000
Message-ID: <273765.c1869836758@nixpkgs.nixlore.dev>
In-Reply-To: <273765@nixpkgs.nixlore.dev>
References: <273765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273765#issuecomment-1869836758
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped agda-categories. No response from agdarsec, so we might as well mark it broken.

-----------

I had to increase the maximum heap for building agda-categories after the update. Weirdly enough, this is the *third* Agda project I know of that has recently started exceeding the maximum heap size (the other two being agda-unimath and 1lab), but this doesn't seem to be correlated to the Agda 2.6.4.1 bump... Does anyone have an explanation, or is this just a funny coincidence?
