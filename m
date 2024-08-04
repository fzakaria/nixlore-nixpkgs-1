From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haxe: 4.3.4 -> 4.3.5
Date: Sun, 04 Aug 2024 18:59:08 +0000
Message-ID: <332277.c2267636770@nixpkgs.nixlore.dev>
In-Reply-To: <332277@nixpkgs.nixlore.dev>
References: <332277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332277#issuecomment-2267636770
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it looks the issue persists upon rerunning it. I recommend testing locally as well with the command I used above.
> 
> Result of `nixpkgs-review pr 332277` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 9 packages failed to build:

I tried running the haxe binary locally before pushing, and it worked alright. I haven't tried nixpkgs-review though.
