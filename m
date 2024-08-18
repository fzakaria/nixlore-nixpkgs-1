From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 13:07:27 +0000
Message-ID: <335110.c2295256799@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295256799
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the release channel should be fine given the `sudo` fix?

I'm not sure about that, yet. There are more cases where `*Array` had been used for the ability to pass whitespace. I'll need to look into those first, it could very well be that we have more than just sudo broken right now.

Edit: Ah, of course, we have the fallback to the old behavior already. So yes, of course, all should be good right now.
