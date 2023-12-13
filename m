From: "ardishko" <ardishko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vinegar: add segrevert patch for wine
Date: Wed, 13 Dec 2023 10:04:00 +0000
Message-ID: <273810.c1853614047@nixpkgs.nixlore.dev>
In-Reply-To: <273810@nixpkgs.nixlore.dev>
References: <273810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273810#issuecomment-1853614047
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't wine 9.0-rc1 fix this issue with roblox being unplayable?

Yes, I saw that the patch was in there in wine-staging while using your package from the master branch but WINE still failed to launch Roblox, so I'm guessing that the behaviour is inconsistent and also the flatpak for vinegar provides said patch to ensure that the game runs as intended so this patch is pretty standard for vinegar. Note that I am sourcing this from their website so if needed I can help maintain the package's functionality.
