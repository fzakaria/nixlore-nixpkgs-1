From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Wed, 24 Jul 2024 03:04:17 +0000
Message-ID: <329005.c2246772542@nixpkgs.nixlore.dev>
In-Reply-To: <329005@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#issuecomment-2246772542
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is true if r-ryantm actually updates them without an updateScript.

If a future release of Ryanbot becomes aware of these packages, this line of reasoning will fail.
Further, if a human person eventually updates this packages, the effect will be the same as a bot - the maintainer will be pinged.

Nonetheless I removed the package from @wuyoli, and I will remove the ones from @leungbk tomorrow.
