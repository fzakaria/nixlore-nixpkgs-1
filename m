From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pinchflat
Date: Sat, 30 Nov 2024 10:55:02 +0000
Message-ID: <351127.c2508921552@nixpkgs.nixlore.dev>
In-Reply-To: <351127@nixpkgs.nixlore.dev>
References: <351127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351127#issuecomment-2508921552
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also love for this to be available, and have [started working on it](https://github.com/NixOS/nixpkgs/compare/master...charludo:nixpkgs:init-pinchflat), albeit currently with some difficulties relating to `exqlite`.

Additionally, the project currently uses hardcoded paths for downloads and configs (`/downloads` and `/config`), which are perfectly fine in docker-based setups, but clearly a problem in our context. I have opened an upstream issue about it: kieraneglin/pinchflat#490.
