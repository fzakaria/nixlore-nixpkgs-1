From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiohttp: 3.11.18 -> 3.12.10
Date: Sat, 31 May 2025 23:27:39 +0000
Message-ID: <410940.c2925968332@nixpkgs.nixlore.dev>
In-Reply-To: <410940@nixpkgs.nixlore.dev>
References: <410940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410940#issuecomment-2925968332
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks aiohttp-fast-zlib and home-assistant already pins aiohttp==3.12.6 with aiohttp-fast-zlib==0.2.3. :shrug:
