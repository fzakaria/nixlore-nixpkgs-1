From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snapcraft: 8.9.2 -> 8.9.4
Date: Sat, 14 Jun 2025 15:08:23 +0000
Message-ID: <416454.c2972822451@nixpkgs.nixlore.dev>
In-Reply-To: <416454@nixpkgs.nixlore.dev>
References: <416454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416454#issuecomment-2972822451
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now understand that the aarch64-linux failures were in the **dependencies** and not in snapcraft itself. So just to make sure: Fixing this here is **entirely optional**. Especially, because there seem to be more :)

Edit: Although I see that you are maintaining those deps as well, so it doesn't really matter for you where to fix it, I guess. Might as well do it here.
