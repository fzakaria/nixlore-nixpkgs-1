From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Tue, 17 Sep 2024 11:09:56 +0000
Message-ID: <298944.c2355368008@nixpkgs.nixlore.dev>
In-Reply-To: <298944@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#issuecomment-2355368008
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebasing on top of the new playwright release in master and using --disable-gpu seem to have fixed the test, @teto?

The webkit minibrowser is broken inside the test, but seems to work outside of it. I excluded it from the test for now, as my priority was to get firefox working and a nixos vm test for the browsers to begin with :)
