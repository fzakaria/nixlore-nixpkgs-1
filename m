From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.torchio: 0.20.17 -> 0.20.21
Date: Fri, 18 Jul 2025 22:41:04 +0000
Message-ID: <424196.c3091092050@nixpkgs.nixlore.dev>
In-Reply-To: <424196@nixpkgs.nixlore.dev>
References: <424196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424196#issuecomment-3091092050
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems ofborg may have revealed some flakyness, could you look into it?

Looks like it was the nibabel breakage fixed in #423726, not `torchio` test flakiness.
