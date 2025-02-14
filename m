From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Fri, 14 Feb 2025 12:40:15 +0000
Message-ID: <379768.c2659238090@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#issuecomment-2659238090
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned previously, I'll probably work on the remaining errors in separate PRs.

- `truecrack-cuda` fixed in https://github.com/NixOS/nixpkgs/pull/382028

- `python3Packages.boxx` (and python3Packages.bpycv which depends on that) fixed in https://github.com/NixOS/nixpkgs/pull/382056

- `python3Packages.pytensor` is marked as broken because it is not compatible with numpy 2.x but this is being fixed in upstream as we speak: https://github.com/pymc-devs/pytensor/pull/1194
