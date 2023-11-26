From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/forgejo: changelog and migration instructions
Date: Sun, 26 Nov 2023 09:48:44 +0000
Message-ID: <267248.r1749222650@nixpkgs.nixlore.dev>
In-Reply-To: <267248@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248#pullrequestreview-1749222650
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully tested the *migration by gitea-impersonation* approach, it works like a charm.
As I made the error of running gitea on mariadb and renaming databases there is kind of a pain, I unfortunately could not verify the full migration instructions.

Apart from that I discovered a typo. I can of course submit a follow-up PR for this, but preferred to keep the review feedback tied to the original PR.
