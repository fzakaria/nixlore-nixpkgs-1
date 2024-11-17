From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.0rc2 -> 1.0rc4
Date: Sun, 17 Nov 2024 00:35:29 +0000
Message-ID: <356605.c2480869831@nixpkgs.nixlore.dev>
In-Reply-To: <356605@nixpkgs.nixlore.dev>
References: <356605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356605#issuecomment-2480869831
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream bug https://github.com/FreeCAD/FreeCAD/issues/10514 has not been marked fixed yet, but it looks like there is a submit that should fix it.

LGTM, but I'd probably coordinate also with #347776 that adds some more configurability to FreeCAD so that you don't run into merge conflicts.
