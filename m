From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.lockfile: Remove usage of nose; modernize
Date: Sun, 22 Sep 2024 17:53:11 +0000
Message-ID: <343765.c2366894175@nixpkgs.nixlore.dev>
In-Reply-To: <343765@nixpkgs.nixlore.dev>
References: <343765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343765#issuecomment-2366894175
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, I’m not sure if pytest tries to run tests in parallel but if it does it should definitely be disabled for these cursed tests that mutate global state.

Pytest only parallelizes with `pytest-xdist` installed, which is not the case here. Good catch though.
