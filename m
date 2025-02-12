From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: init lib.fallback
Date: Wed, 12 Feb 2025 00:33:31 +0000
Message-ID: <380605.c2652366254@nixpkgs.nixlore.dev>
In-Reply-To: <380605@nixpkgs.nixlore.dev>
References: <380605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380605#issuecomment-2652366254
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you link to some example code that would benefit from this?
> 
> Not a fan of the weak typing, there's no precedent for "truthy/falsy" in `lib`, and I'm not missing it, because it can give confusing results.

Hm yeah. Maybe it makes more sense to speak about the value beeing 'empty' or 'neutral'. Establishing a better mental model than thruthy/falsey.

I'll also add some links where this could been used to the description.
