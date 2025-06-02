From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amp-cli: 0.0.1748404992-ga3f78f -> 0.0.1748865683-g71e54e
Date: Mon, 02 Jun 2025 12:35:47 +0000
Message-ID: <411982.c2930474781@nixpkgs.nixlore.dev>
In-Reply-To: <411982@nixpkgs.nixlore.dev>
References: <411982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411982#issuecomment-2930474781
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bit confused, that was kinda what I had before?

You had a clean two commits to start with - and then added the finalAttrs on top. No proper commit message for that change - and also the first commit still introduced the anti-pattern (`amp-cli` as argument) - and was only later changed to use finalAttrs. I just asked to make them "clean two commits" again ;)

> I will make it a clean two commit PR though.

Yes, exactly that.
