From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rs: fix darwin
Date: Mon, 15 Apr 2024 12:10:17 +0000
Message-ID: <304129.c2056683691@nixpkgs.nixlore.dev>
In-Reply-To: <304129@nixpkgs.nixlore.dev>
References: <304129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304129#issuecomment-2056683691
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct. And it's common to use a patch which doesn't require a conditional in nixpkgs as long as it's possible across all systems. There's no hard rule as far as I've seen.
I'll patch up intel-darwin before merging though.
