From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: allow specifying FirewallMark mask
Date: Sat, 27 Jul 2024 22:27:02 +0000
Message-ID: <329262.c2254270046@nixpkgs.nixlore.dev>
In-Reply-To: <329262@nixpkgs.nixlore.dev>
References: <329262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329262#issuecomment-2254270046
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm torn between "this is annoying & unlikely to happen, so let's let networkd handle it" and "this is networking related, and if it makes networkd not set up some important interface somewhere, no one's going to be happy". I guess I'll give it a try and see whether the implementation would be *that* annoying.
