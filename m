From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox: 3.38 -> 3.40
Date: Fri, 15 Dec 2023 14:57:34 +0000
Message-ID: <266855.c1858014560@nixpkgs.nixlore.dev>
In-Reply-To: <266855@nixpkgs.nixlore.dev>
References: <266855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266855#issuecomment-1858014560
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I'm using 23.11. It broke on `master`. I bisected it: the offending commit is #273232

I guess we need to figure why it broke, or switch wine version
