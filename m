From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Thu, 28 Nov 2024 17:29:31 +0000
Message-ID: <274836.c2506557348@nixpkgs.nixlore.dev>
In-Reply-To: <274836@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#issuecomment-2506557348
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it imply updates? Or they will require keeping an older SDL around?

IMO it would be entirely fine to proceed as-is and defer fixing those 3 drvs to later PRs, assuming @pbsds' analysis is still up-to-date.

Longer term:
- `hheretic`/`hhexen` are under active maintenance, so I would expect upstream to either provide a fix for their buildsystem to be compatible with current versions of SDL, or at least merge one if we write it ;
- `powermanga` seems to be unmaintained since 2015, so I believe it would be more reasonable to make it as broken than keep an older version of SDL just for it; of course, that shouldn't stop anyone from writing a compatibility patch (which I'd *guess* would be similar to the fix for the other 2 drvs)

I'm currently too ill/tired to volunteer to fix those 3 drvs, though.  :(
