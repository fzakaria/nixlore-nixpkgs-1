From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Mon, 15 Jul 2024 10:14:10 +0000
Message-ID: <324248.c2228153033@nixpkgs.nixlore.dev>
In-Reply-To: <324248@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#issuecomment-2228153033
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is Status the only user of this code? If it’s specialized to their specific needs around version compatibility – which is fair enough – maybe it should just be split out into a repository of their own rather than being in Nixpkgs?

Edit: okay, I see it’s been around for quite a few years right now, so I might be off the mark here :)
