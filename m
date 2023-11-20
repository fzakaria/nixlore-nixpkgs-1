From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.adafruit-nrfutil: fix tests for 0.5.3.post17
Date: Mon, 20 Nov 2023 00:26:45 +0000
Message-ID: <263877.c1818035084@nixpkgs.nixlore.dev>
In-Reply-To: <263877@nixpkgs.nixlore.dev>
References: <263877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263877#issuecomment-1818035084
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this PR went through the cracks. Can you rebase and fetch your test fix as a patch? This is preferable to removing the relationship between `src.rev` an `version`. There are no other meaningful changes past 0.5.3.post17..
