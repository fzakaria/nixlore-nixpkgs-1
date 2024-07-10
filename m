From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Wed, 10 Jul 2024 03:47:46 +0000
Message-ID: <325562.c2219488736@nixpkgs.nixlore.dev>
In-Reply-To: <325562@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#issuecomment-2219488736
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we have a "small" problem: Darwin users will need to call `pcsx2-bin` instead of merely `pcsx`.

If this is such a big issue, I can rename pcsx2 to pcsx2-src and green-alias both according to the platform.
