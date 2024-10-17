From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Thu, 17 Oct 2024 07:16:42 +0000
Message-ID: <348697.c2418751362@nixpkgs.nixlore.dev>
In-Reply-To: <348697@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#issuecomment-2418751362
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it makes sense to merge this as it will at least unbreak the packages that don’t use any of the other modules (though that means it won’t help e.g. Anki and Calibre). I’m not super comfortable about having the guaranteed‐to‐break URL in here with no fallbacks, but if there aren’t any web archives accepting open submissions right now I suppose we have little choice.
