From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `man install` reports corrupt index cache
Date: Tue, 17 Dec 2024 23:25:43 +0000
Message-ID: <287316.c2549883724@nixpkgs.nixlore.dev>
In-Reply-To: <287316@nixpkgs.nixlore.dev>
References: <287316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287316#issuecomment-2549883724
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still hitting this on 24.11. I explicitly have `documentation.man.generateCaches` set to false, so it's not that. A friend of mine *isn't* hitting the same issue, though. No clue why.
