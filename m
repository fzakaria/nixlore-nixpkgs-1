From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jqjq: init at 0-unstable-2025-06-02
Date: Sun, 29 Jun 2025 04:01:23 +0000
Message-ID: <420108.c3016276614@nixpkgs.nixlore.dev>
In-Reply-To: <420108@nixpkgs.nixlore.dev>
References: <420108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420108#issuecomment-3016276614
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As @yzhou216 has a history of [requesting](https://github.com/NixOS/nixpkgs/issues/390317) [questionable](https://github.com/NixOS/nixpkgs/issues/420076) [software](https://github.com/NixOS/nixpkgs/issues/420074), I don't think we should entertain this any further.

Thanks for the comment here.  First, just a note that I was not intensionally requesting "questionable" software.  I always thought that it's a good thing to request packages on Nixpkgs as a way to improve the package availability for Nix.  Now that a few people had pointed out the intention of remove package request template, I now understand the policy better, so thank you for the replies.  Last but not least, could you please give me some criteria for what's considered "questionable" packages?  The few points defined in the `README` are very vague imo.  For example, it states:

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

Do we have a defined amount such as how many starts there are?  [`jqjq`](https://github.com/wader/jqjq) currently has 725 stars on GitHub, would that be considered used by many others?
