From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: fix memory usage bug, add test, update
Date: Fri, 14 Feb 2025 17:42:58 +0000
Message-ID: <381281.r2618440109@nixpkgs.nixlore.dev>
In-Reply-To: <381281@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281#pullrequestreview-2618440109
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this out, and the addition of pipewire enabled me to screenshare! There's more work to do, I think, because I did get a hang when leaving a meeting, and I was only able to screenshare _once_: the second time all that was shared was a black screen. Super finicky and buggy -- thanks Zoom. We'll work it out, and getting able to _run_ at all is a big win. I'll merge this PR. Thanks for working on it, @yarny0, and ping me on future PRs if you keep at it.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
