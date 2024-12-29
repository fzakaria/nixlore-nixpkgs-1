From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xar: fix build on GCC14
Date: Sun, 29 Dec 2024 12:09:04 +0000
Message-ID: <368920.c2564704335@nixpkgs.nixlore.dev>
In-Reply-To: <368920@nixpkgs.nixlore.dev>
References: <368920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368920#issuecomment-2564704335
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already patch the source quite extensively – might it be possible to fix these problems at the root instead? (Upstreaming is hopeless, of course, due to Apple, but we’re already managing a substantial patch set.)
