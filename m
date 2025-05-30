From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] satty: 0.18.0 -> 0.18.1
Date: Fri, 30 May 2025 12:20:28 +0000
Message-ID: <412315.c2922247778@nixpkgs.nixlore.dev>
In-Reply-To: <412315@nixpkgs.nixlore.dev>
References: <412315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412315#issuecomment-2922247778
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current version (0.18.0) suffers from a regression which introduced a crash with cryptic error message when no config file is present (default).
[upstream ref](https://github.com/gabm/Satty/releases/tag/v0.18.1)

it is fixed in 0.18.1
