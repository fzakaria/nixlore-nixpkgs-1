From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: Random crashes since upgrading to 23.11
Date: Sat, 04 Jan 2025 20:48:00 +0000
Message-ID: <274999.c2571407818@nixpkgs.nixlore.dev>
In-Reply-To: <274999@nixpkgs.nixlore.dev>
References: <274999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274999#issuecomment-2571407818
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following commits applied to `pantheon.gala` and notifications enabled, I haven't encountered a notifications-related crash (or any crash of Pantheon in general, AFAICR) in almost a month:

- https://github.com/elementary/gala/pull/1805
  - https://github.com/elementary/gala/commit/186e9a304a02bcef01a97a4336438c2969c57754
- https://github.com/elementary/gala/pull/2129 (this one was superseded by another PR, + a fix-up PR)
  - https://github.com/elementary/gala/commit/719c2dbfe1975bc307892ddeb4e51fd9b8b784d4

The latter required manual backporting, though maybe this could be worked around by also applying some commit in-between to fix what the failed hunk(s) are looking for.
