From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_anki_25.02.5_=E2=86=92_25.07?=
Date: Mon, 14 Jul 2025 22:07:17 +0000
Message-ID: <422471.c3071178141@nixpkgs.nixlore.dev>
In-Reply-To: <422471@nixpkgs.nixlore.dev>
References: <422471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422471#issuecomment-3071178141
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a draft PR for 25.07.2 over here: https://github.com/NixOS/nixpkgs/pull/425219

If anyone wants to verify it works on their machine, I'd appreciate knowing about any issues!

As above, it's still using `uv sync` with a fixed-output-derivation, so I'm not sure if this is actually an okay approach, but it does seem pragmatic to find out, since I'm pretty sure this is by far the easiest approach
