From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Sun, 26 Jan 2025 22:24:29 +0000
Message-ID: <341663.c2614615117@nixpkgs.nixlore.dev>
In-Reply-To: <341663@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#issuecomment-2614615117
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi I'm alright with these changes. I believe an assertion is the better option if we know for sure a value doesn't make sense with a certain configuration.

I was somewhat skeptical of this being part of the same module instead of its own module, but as amneziawg is literally a fork, it's reasonable that it shares a lot of code with the mainline wireguard and wg-quick module. This change also opens the door for easily using other forks, which I think is very valuable.

Approved under the condition the suggestion by @azahi is implemented.
