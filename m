From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Thu, 12 Sep 2024 13:43:49 +0000
Message-ID: <298944.c2346328572@nixpkgs.nixlore.dev>
In-Reply-To: <298944@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#issuecomment-2346328572
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto It is, thank you! I did try this week, but curiously enough, chromium - the only browser working on master - started to fail in headless VM tests while it works fine with a display (i.e. in driverInteractive or a normal shell).

Going to push that branch when I am back at my PC so others can help finding out what the issue here might be.
