From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: preserve runtime directory
Date: Sun, 24 Aug 2025 15:39:22 +0000
Message-ID: <407068.c3218195272@nixpkgs.nixlore.dev>
In-Reply-To: <407068@nixpkgs.nixlore.dev>
References: <407068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-3218195272
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think even if they were all running as the same user, systemd would still consider the directory to be owned by a particular instance, and change the ownership after that instance exits, but I could be wrong.
