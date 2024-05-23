From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.marimo: 0.6.0 -> 0.6.2
Date: Thu, 23 May 2024 07:38:44 +0000
Message-ID: <313178.c2126434314@nixpkgs.nixlore.dev>
In-Reply-To: <313178@nixpkgs.nixlore.dev>
References: <313178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313178#issuecomment-2126434314
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fun fact: I think pyyaml is somehow a dep of pytest, so the missing dep didn't break tests.

I don't think that is the case. They use it themselves for doc tests only.
