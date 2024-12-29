From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: 1.0.3 -> 1.0.4
Date: Sun, 29 Dec 2024 20:38:19 +0000
Message-ID: <358972.c2564833327@nixpkgs.nixlore.dev>
In-Reply-To: <358972@nixpkgs.nixlore.dev>
References: <358972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358972#issuecomment-2564833327
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Annoying. I’m afraid I have no idea why since it doesn’t seem like their build system is conditioning on Darwin at all and I don’t see anything in our Boost package that would leave components out on Darwin. I’ll try to take a look later.

those directories are missing under darwin  `boost.dev/lib/cmake` but they exist under linux for some reason.
