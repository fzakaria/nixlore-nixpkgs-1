From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] invidious: 0.20.1-unstable-2024-04-10 -> 2.20240427
Date: Mon, 29 Apr 2024 18:17:38 +0000
Message-ID: <307083.c2083365654@nixpkgs.nixlore.dev>
In-Reply-To: <307083@nixpkgs.nixlore.dev>
References: <307083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307083#issuecomment-2083365654
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to ease using the update script i think we should just stick to the existing `versions.json` to make things a bit easier on us. as i can't push to this branch, i've updated the update script and fixed the invidious version string here: https://github.com/GaetanLepage/nixpkgs/compare/invidious...999eagle:nixpkgs:invidious

the last commit on there might be out of scope for this pr but it would allow easily overriding the version of invidious to build which i feel would be good for allowing people to continue tracking `master` directly
