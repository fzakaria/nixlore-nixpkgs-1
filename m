From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent, fetchipfs: default to unfree
Date: Fri, 01 Dec 2023 06:57:10 +0000
Message-ID: <271210.c1835567644@nixpkgs.nixlore.dev>
In-Reply-To: <271210@nixpkgs.nixlore.dev>
References: <271210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271210#issuecomment-1835567644
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we need to ban derivations at hydra than we should have an explicit meta attribute that does that, because "unfree" is a quintessentially vague word that is open for interpretation in any regard.
