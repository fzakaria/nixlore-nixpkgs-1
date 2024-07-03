From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "neomutt: 20231221 -> 20240425"
Date: Wed, 03 Jul 2024 11:42:03 +0000
Message-ID: <318819.c2205879598@nixpkgs.nixlore.dev>
In-Reply-To: <318819@nixpkgs.nixlore.dev>
References: <318819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318819#issuecomment-2205879598
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update of neomutt introduces other regressions: over several machine this update consistently prevents neomutt from launching when using `neomutt-notmuch`. I am also in favor of reverting https://github.com/NixOS/nixpkgs/pull/305817.
