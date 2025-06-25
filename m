From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: init at 0.1.5
Date: Wed, 25 Jun 2025 16:12:12 +0000
Message-ID: <419945.c3005355832@nixpkgs.nixlore.dev>
In-Reply-To: <419945@nixpkgs.nixlore.dev>
References: <419945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419945#issuecomment-3005355832
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like you beat me to it by literally a minute 😂

I had this happen to me too with updating some packages 😄

> I can close my draft but was wondering if you have thoughts on using the npm registry package instead (so we can have an update.sh script)?

We can use `passthru.updateScript = nix-update-script { };`. I don't see any benefit in using the npm registry over GitHub, and afaik it's preferred too
