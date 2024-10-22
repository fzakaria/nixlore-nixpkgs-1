From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonMail Bridge 3.14 fails to start on Nixos unstable with Qt 6.8
Date: Tue, 22 Oct 2024 07:30:59 +0000
Message-ID: <350165.c2428476879@nixpkgs.nixlore.dev>
In-Reply-To: <350165@nixpkgs.nixlore.dev>
References: <350165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350165#issuecomment-2428476879
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @michelealbrigo may be easier to use https://search.nixos.org/options?channel=unstable&query=services.protonmail-bridge

I've looked into that, but I could not figure out how to make it log into my account (in hindsight, maybe let it start, then stop it manually, so the lock file gets removed, then start it in CLI, log-in, exit and finally start it again as a system, eventually with the same keyring hack I described before).
