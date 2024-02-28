From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Yuzu: create multiplayer service module
Date: Wed, 28 Feb 2024 18:18:40 +0000
Message-ID: <280731.c1969574140@nixpkgs.nixlore.dev>
In-Reply-To: <280731@nixpkgs.nixlore.dev>
References: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731#issuecomment-1969574140
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I choose to make everything overridable so that everything is handled in one and unique way.

I also thought that some people would be happy to hide any information that could leak which room their server were hosting (room name, preferred game, port...). I'm personally happy that these pieces of information were hidden from my publically accessible nixos flake.

Could you give me a list of which variables you'd like to see made non-overridable by secrets?
