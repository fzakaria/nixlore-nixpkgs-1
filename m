From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Yuzu: create multiplayer service module
Date: Wed, 28 Feb 2024 18:28:11 +0000
Message-ID: <280731.c1969589044@nixpkgs.nixlore.dev>
In-Reply-To: <280731@nixpkgs.nixlore.dev>
References: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731#issuecomment-1969589044
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, given the constraints (runtime secrets given as arguments to the program and correctly escaping whitespaces at each step) I tried to make this as simple as possible.

I really get your feeling and it's not after battling a few days with all the corner cases that I ended up with this solution. I started simple and only after I tried everything else, I added some indirection, some script or some weird escaping.

I really don't pretend it's the best solution, but I can attest that I gave a fight against all the non-inherent complexity that I could find.
