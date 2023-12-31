From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn-timer: unstable-2023-08-07 -> unstable-2024-03-05
Date: Sun, 31 Dec 2023 18:54:21 +0000
Message-ID: <277787.r1799684726@nixpkgs.nixlore.dev>
In-Reply-To: <277787@nixpkgs.nixlore.dev>
References: <277787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277787#pullrequestreview-1799684726
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the .desktop file, we should change `env` (and `urn-gtk`) to absolute paths.

The darwin failure seems unrelated to the update
