From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.1.6 -> 24.2.1, now with 100% less Libgbm Thing(tm)
Date: Mon, 26 Aug 2024 06:05:09 +0000
Message-ID: <332413.c2309391562@nixpkgs.nixlore.dev>
In-Reply-To: <332413@nixpkgs.nixlore.dev>
References: <332413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332413#issuecomment-2309391562
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split the commit in half: the Mesa bump itself is actually pretty trivial if we're fine with the 40MB $out increase, and The Libgbm Thing(tm)(r) applies very minimal changes on top of that.
