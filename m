From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-firmware 20250613 -> 20250621
Date: Sun, 22 Jun 2025 08:19:56 +0000
Message-ID: <418764.c2994035125@nixpkgs.nixlore.dev>
In-Reply-To: <418764@nixpkgs.nixlore.dev>
References: <418764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418764#issuecomment-2994035125
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like that we would be backporting an unofficial linux-firmware release that contains even more AMD firmware updates that are untested. I would like to revert the 20250613 bump on the stable branches to have a working stable NixOS and get this into master for testing before we push this to stable.

Opinions?
