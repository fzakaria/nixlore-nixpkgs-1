From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Fri, 28 Jun 2024 07:15:47 +0000
Message-ID: <322625.c2196291626@nixpkgs.nixlore.dev>
In-Reply-To: <322625@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#issuecomment-2196291626
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you decide de fetch from pypi against fetching the source from github ? Just out of curiosity, the changes look good.

I've had a "rule" in the back of my mind that python packages should use pypi instead of source repos when they're packaged, but I cannot find any such recommendation in nixpkgs or where I got that into my mind so :shrug: I can change back to github if you want of course
