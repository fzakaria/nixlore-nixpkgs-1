From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readeck: improve systemd start target
Date: Sun, 25 May 2025 18:55:20 +0000
Message-ID: <410871.c2908005762@nixpkgs.nixlore.dev>
In-Reply-To: <410871@nixpkgs.nixlore.dev>
References: <410871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410871#issuecomment-2908005762
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I tripped on that part too. Thats why the example is hard-wired to localhost-only.

I feel that it's exactly how I'd configure it to use it with a reverse proxy though. I'm afraid this example will push beginners to configure the secret key in a bad way instead of having them understand why they need to set it up in `environmentFile`.
