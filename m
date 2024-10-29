From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.8.2 -> 1.10.2
Date: Tue, 29 Oct 2024 18:33:28 +0000
Message-ID: <352103.c2445049253@nixpkgs.nixlore.dev>
In-Reply-To: <352103@nixpkgs.nixlore.dev>
References: <352103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352103#issuecomment-2445049253
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you try building with gcc-arm-embedded-11?

I forgot to mention that I excluded `gcc-arm-embedded-11` because it doesn't support `aarch64-darwin` which is one of the platforms that I needed blackmagic to work on. I'm guessing that it would succeed in building it on the platforms that it does support but have not tested it.
