From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Mon, 28 Apr 2025 17:25:00 +0000
Message-ID: <402539.c2835965353@nixpkgs.nixlore.dev>
In-Reply-To: <402539@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#issuecomment-2835965353
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is a good idea. Chromium is an optional dep. It's so heavy and shouldn't be bundled.

I see, it is heavy yes.
But it's a design decision from mcat, so users should be aware before installing I think ?

Whats the other option ?
>  I thought this function should be removed and it should throws an error directly..

Do you mean like applying a git patch ?
