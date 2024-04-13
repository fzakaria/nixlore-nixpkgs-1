From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: don't use `services.postgresql.initialScript` in setup example
Date: Sat, 13 Apr 2024 20:07:09 +0000
Message-ID: <302586.c2053745966@nixpkgs.nixlore.dev>
In-Reply-To: <302586@nixpkgs.nixlore.dev>
References: <302586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302586#issuecomment-2053745966
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/80447 I regret it quite much that we had an automatic way of creating databases with no reasonable way to perform upgrades then.

There are discussions about better approaches than ensure*-style options (https://github.com/NixOS/nixpkgs/issues/206467 and linked issues) and I hope we'll get there eventually. Until then my stance will be to have less of that magic.

Feel free to file a patch or issue anyways if you disagree.

That said, the effectively fixes a documentation bug, so I don't consider this blocking and I'd merge now.
