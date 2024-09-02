From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-signal: 0.6.3 -> 0.7.0
Date: Mon, 02 Sep 2024 18:48:21 +0000
Message-ID: <337534.c2325200921@nixpkgs.nixlore.dev>
In-Reply-To: <337534@nixpkgs.nixlore.dev>
References: <337534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337534#issuecomment-2325200921
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @frederictobiasc You're correct about envsubst of course, so that'll work fine. Please apply the changes from [#337534 (review)](https://github.com/NixOS/nixpkgs/pull/337534#pullrequestreview-2273882035) so double puppeting continues to work.

done

Regarding your comment about `encryption.pickle_key = ""`: I created a manual section about upgrading configurations. Probably we'll generalize this in the future™ to apply for all mautrix bridges.
