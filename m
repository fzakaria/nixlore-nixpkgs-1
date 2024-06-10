From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Mon, 10 Jun 2024 15:05:05 +0000
Message-ID: <305817.c2158610803@nixpkgs.nixlore.dev>
In-Reply-To: <305817@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#issuecomment-2158610803
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heap-use-after free isn't something I had on the agenda for testing neomutt, @RaitoBezarius. Would you be willing to share some details from which some test notes for future update could be created?

Yes, as we have done it in the past updates with @Ma27, we just run Neomutt with ASAN for some time before merging upgrades, as we always uncovered various issues as upstream is doing a bunch of refactors and disentangling global state.
