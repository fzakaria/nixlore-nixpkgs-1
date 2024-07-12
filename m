From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbeautify: 1.4.0 -> 2.4.1
Date: Fri, 12 Jul 2024 18:24:03 +0000
Message-ID: <326617.r2175504328@nixpkgs.nixlore.dev>
In-Reply-To: <326617@nixpkgs.nixlore.dev>
References: <326617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326617#pullrequestreview-2175504328
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. "bump version" is redundant. Remove it from commit message;
2. QOL:
   1. remove the `with lib;` and prefix `licenses.mit` and `platforms.darwin` with `lib.`;
   2. set `sourceProvenance` accordingly
