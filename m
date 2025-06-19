From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules: Add `_prefix` module argument, improve error, add docs
Date: Thu, 19 Jun 2025 14:07:06 +0000
Message-ID: <398839.r2943176331@nixpkgs.nixlore.dev>
In-Reply-To: <398839@nixpkgs.nixlore.dev>
References: <398839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398839#pullrequestreview-2943176331
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a nice change. Approving after reading #97378 

i think that PR was closed because back then, it seemed not relevant and the only concern was accessing the scope via `list` vs keeping track as a user of the `lexical scope` manually.
This PR, now tracks the scope as an internal feature of the module system. Which is potentially a great UX improvement i think. My only concern is that it could open up a lot of possibilities, but those where possible earlier as well, they would only require more boilerplate code from the user.

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
