From: "asappia" <asappia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Tue, 11 Feb 2025 05:32:09 +0000
Message-ID: <375260.c2649833939@nixpkgs.nixlore.dev>
In-Reply-To: <375260@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#issuecomment-2649833939
X-GitHub-Login: asappia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once @numinit's [request](https://github.com/NixOS/nixpkgs/pull/375260/files#r1948532712) has been made, this will be good.

> Yeah, to add on: an installCheckPhase is probably a decent idea for packages in general to have. Usually it checks that something easy matches, like the version. I just iterated through all the binaries in $out and called them with --version. You're free to borrow that one :-)

Done
