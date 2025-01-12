From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiohappyeyeballs: sphinx-autobuild is unneeded
Date: Sun, 12 Jan 2025 23:00:52 +0000
Message-ID: <373260.c2585953871@nixpkgs.nixlore.dev>
In-Reply-To: <373260@nixpkgs.nixlore.dev>
References: <373260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373260#issuecomment-2585953871
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (And still haven't idea, why it affect so much packages, probably somewhere another unnessesary build dep supplied)

It is a dependency of aiohttp, a popular async http library consumed by lots of packages.
