From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging-next-24.11] Node.js backports
Date: Sun, 05 Jan 2025 17:48:36 +0000
Message-ID: <371149.c2571702074@nixpkgs.nixlore.dev>
In-Reply-To: <371149@nixpkgs.nixlore.dev>
References: <371149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371149#issuecomment-2571702074
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that helps, I've opened https://github.com/NixOS/nixpkgs/pull/371201

> (We could potentially just upgrade `libuv` next cycle on 24.11, I don’t know if it’s breaking or not?)

I didn't follow that closely but I don't think it created any breakage when it was updated on `master`/`staging`, so I'd expect it to not be too breaking – I tried to do that in https://github.com/NixOS/nixpkgs/pull/368368 but didn't find the time to investigate the ofborg failures
