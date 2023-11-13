From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocypher: 3.1.3 -> 4.0.2
Date: Mon, 13 Nov 2023 15:19:55 +0000
Message-ID: <267095.c1808365522@nixpkgs.nixlore.dev>
In-Reply-To: <267095@nixpkgs.nixlore.dev>
References: <267095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267095#issuecomment-1808365522
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package had a nixos specific patch, but I don't think it's still needed in this version.

You are right, that patch is part of 4.0.2 now (https://github.com/LoupVaillant/Monocypher/pull/239).

> I tested on x64, maybe it was needed for a different architecture?

It was needed for cross-compilation. It fixed in 4.0.2.
