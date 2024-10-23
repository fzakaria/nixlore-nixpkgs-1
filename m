From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: 0-unstable-2024-05-14 -> 0-unstable-2024-10-13
Date: Wed, 23 Oct 2024 13:55:02 +0000
Message-ID: <349776.c2432288649@nixpkgs.nixlore.dev>
In-Reply-To: <349776@nixpkgs.nixlore.dev>
References: <349776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349776#issuecomment-2432288649
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failures on OfBorg are in `dosbox` due to #337805, works for me (after rebuilding `SDL` locally, otherwise I run into a SIGILL - boo-womp).
