From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Fri, 02 Aug 2024 07:36:51 +0000
Message-ID: <326699.c2264762895@nixpkgs.nixlore.dev>
In-Reply-To: <326699@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#issuecomment-2264762895
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these tags were yanked. See https://github.com/libsdl-org/SDL/issues/10367

Quoting from upstream:
> Because the API is changing daily and we don't want people to freeze on a specific version. We have an ABI stable release coming soon, and we'll tag that for people to play with.

Based on this, the package here could be merged as is (though i'll give it a commit rev bump) IMO. An equally good alternative would be waiting for that stable ABI release soon :tm:. Feedback welcome :)
