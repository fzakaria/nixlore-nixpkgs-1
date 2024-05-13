From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Mon, 13 May 2024 08:10:51 +0000
Message-ID: <308801.c2106920959@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2106920959
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends whether this would break anything for anybody in practice.  I've drawn attention to this PR in places where users using those platforms are likely to be reachable (#exotic:nixos.org, #networking:nixos.org), and nobody has come forward, so it seems like that's a no, and so that's fine.  It's just important to make sure of that when making this kind of decision.
