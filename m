From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: wrap mailman cli to start as mailman user
Date: Sun, 18 Aug 2024 15:40:31 +0000
Message-ID: <332847.c2295304924@nixpkgs.nixlore.dev>
In-Reply-To: <332847@nixpkgs.nixlore.dev>
References: <332847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332847#issuecomment-2295304924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels like a more correct fix would be to fix mailman to not do that, and instead explain that it's running as the wrong user…

I don't know. Probably but I didn't plan to interact with upstream about this 😅 

> Maybe we could disable the wrapper if sudo is not enabled? If we do this widely, we should have a more generic mechanism for this that takes into account doas, etc…

Done
