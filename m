From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: fix quotes in config path
Date: Wed, 17 Jul 2024 22:58:32 +0000
Message-ID: <319188.c2234560776@nixpkgs.nixlore.dev>
In-Reply-To: <319188@nixpkgs.nixlore.dev>
References: <319188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319188#issuecomment-2234560776
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I could remove the quotes from the string stored in finalConfig, and add quotes around all uses of it. That's probably how i would have done it, personally, I just figured someone wanted the quotes in there.
